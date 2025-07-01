#!/bin/bash

# Check if a name is provided
if [ -z "$1" ]; then
  echo "❌ Please provide a module name. Usage: ./make_module.sh module_name"
  exit 1
fi

# Normalize the module name
MODULE_NAME=$1
BASE_PATH="lib/modules/$MODULE_NAME"

# Create folders
mkdir -p $BASE_PATH/data/data_source
mkdir -p $BASE_PATH/data/models
mkdir -p $BASE_PATH/data/repository

mkdir -p $BASE_PATH/domain/entities
mkdir -p $BASE_PATH/domain/parameters
mkdir -p $BASE_PATH/domain/repository

mkdir -p $BASE_PATH/presentation/blocs
mkdir -p $BASE_PATH/presentation/components
mkdir -p $BASE_PATH/presentation/routes
mkdir -p $BASE_PATH/presentation/screens

# Create files in data layer
touch $BASE_PATH/data/data_source/${MODULE_NAME}_data_source.dart
touch $BASE_PATH/data/data_source/${MODULE_NAME}_remote_data_source_imp.dart
touch $BASE_PATH/data/models/${MODULE_NAME}_model.dart
touch $BASE_PATH/data/repository/${MODULE_NAME}_repository_imp.dart

# Create files in domain layer
touch $BASE_PATH/domain/entities/${MODULE_NAME}_entity.dart
# parameters folder left empty
touch $BASE_PATH/domain/repository/${MODULE_NAME}_repository.dart

# Create files in presentation layer
touch $BASE_PATH/presentation/blocs/${MODULE_NAME}_event.dart
touch $BASE_PATH/presentation/blocs/${MODULE_NAME}_bloc.dart
# components folder left empty
touch $BASE_PATH/presentation/routes/${MODULE_NAME}_route.dart
touch $BASE_PATH/presentation/screens/${MODULE_NAME}_screen.dart

echo "✅ Module '$MODULE_NAME' created in lib/modules/$MODULE_NAME"
