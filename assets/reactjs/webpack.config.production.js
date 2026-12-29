'use strict'

const path = require('path')
const webpack = require('webpack')
const TerserPlugin = require('terser-webpack-plugin')
const Dotenv = require('dotenv-webpack')

module.exports = {
  mode: 'production',
  devtool: 'cheap-module-source-map',
  entry: {
    bundle: path.join(__dirname, 'src', 'main.js'),
    reactForJQuery: path.join(__dirname, 'src', 'reactForJQuery.js'),
    config: path.join(__dirname, 'src', 'config.js'),
    action_cable_bundle: path.join(__dirname, 'src', 'action_cable_bundle.js')
  },
  output: {
    path: path.join(__dirname, 'dist'),
    filename: '[name].js',
    publicPath: '/dist/'
  },
  module: {
    rules: [
      {
        test: /\.(js|jsx)$/,
        exclude: path.join(__dirname, 'node_modules'),
        use: ['babel-loader']
      }
    ]
  },
  resolve: {
    extensions: ['*', '.js', '.jsx']
  },
  plugins: [
    new Dotenv({
      path: './../../.env.production',
      systemvars: true,
      silent: true
    })
  ],
  optimization: {
    // `ecma: 5` keeps Terser from emitting ES2020 syntax (e.g. the nullish
    // coalescing operator `??`) that the Sprockets/Uglifier compressor used
    // during `rake assets:precompile` is unable to parse.
    minimizer: [new TerserPlugin({ terserOptions: { ecma: 5 } })],
  },
  performance: {
    // The minified bundles are ~600 KiB (bundle) and ~280 KiB
    // (reactForJQuery), mostly `cloudinary-core` and the React app itself.
    // These limits replace webpack's 244 KiB default so the build log stays
    // clean while a size regression still raises a warning. Splitting the
    // bundles with dynamic imports is a separate follow-up.
    maxAssetSize: 700 * 1024,
    maxEntrypointSize: 700 * 1024
  }
}
