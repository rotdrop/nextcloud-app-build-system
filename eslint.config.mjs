import { recommended } from '@nextcloud/eslint-config';
import { defineConfig } from 'eslint/config';

const sourceFiles = [
  '**/*.js',
  '**/*.mjs',
  '**/*.ts',
  '**/*.cts',
  '**/*.mts',
  '**/*.tsx',
];

export default defineConfig([
  ...recommended,
  {
    name: 'nextcloud-app-build-system/unignore-build-ts-types',
    ignores: [
      '!build',
      'build/*',
      '!build/ts-types/',
    ],
  },
  {
    files: ['**/*.vue'],
    rules: {
      'vue/attribute-hyphenation': ['error', 'never'],
      'vue/html-indent': ['error', 2],
      'vue/html-closing-bracket-newline': ['error', {
        singleline: 'never',
        multiline: 'always',
      }],
      'vue/first-attribute-linebreak': [
        'error',
        {
          multiline: 'beside',
        },
      ],
      semi: ['error', 'never'],
      'no-tabs': ['error', {
        allowIndentationTabs: false,
      }],
      indent: ['error', 2],
      '@stylistic/implicit-arrow-linebreak': 'off',
      '@stylistic/indent': ['error', 2],
      '@stylistic/padded-blocks': 'off',
      '@stylistic/space-infix-ops': [
        'error',
        {
          ignoreTypes: true,
        },
      ],
      '@stylistic/function-paren-newline': [
        'error',
        'consistent',
      ],
      'no-mixed-spaces-and-tabs': 'error',
      'no-console': 'off',
      'antfu/top-level-function': 'off',
    },
  },
  {
    files: sourceFiles,
    rules: {
      '@stylistic/function-paren-newline': [
        'error',
        'consistent',
      ],
      '@stylistic/semi': ['error', 'always'],
      '@stylistic/space-infix-ops': [
        'error',
        {
          ignoreTypes: true,
        },
      ],
      '@stylistic/implicit-arrow-linebreak': 'off',
      '@stylistic/member-delimiter-style': [
        'error',
        {
          multiline: {
            delimiter: 'semi',
          },
        },
      ],
      '@stylistic/padded-blocks': 'off',
      '@stylistic/indent': ['error', 2],
      'no-tabs': ['error', {
        allowIndentationTabs: false,
      }],
      indent: ['error', 2],
      'no-mixed-spaces-and-tabs': 'error',
      semi: ['error', 'always'],
      'no-console': 'off',
      'antfu/top-level-function': 'off',
    },
  },
  {
    files: [
      '**/*.ts',
      '**/*.cts',
      '**/*.mts',
      '**/*.tsx',
      '**/*.vue',
    ],
    rules: {
      '@typescript-eslint/no-unused-vars': [
        'warn',
        {
          argsIgnorePattern: '^_',
        },
      ],
    },
  },
]);
