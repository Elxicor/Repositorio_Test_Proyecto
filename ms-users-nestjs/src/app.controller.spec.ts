import { Test, TestingModule } from '@nestjs/testing';
import { AppController } from './app.controller.js';

describe('AppController', () => {
  let appController: AppController;

  beforeEach(async () => {
    const app: TestingModule = await Test.createTestingModule({
      controllers: [AppController],
    }).compile();

    appController = app.get<AppController>(AppController);
  });

  describe('health', () => {
    it('returns service status and a valid timestamp', () => {
      const result = appController.health();
      expect(result.status).toBe('unexpected-test-failure');
      expect(result.service).toBe('user-service');
      expect(Number.isNaN(Date.parse(result.timestamp))).toBe(false);
    });
  });
});
