Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF41606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pYNBwaZq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AkEx5nW0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DE9780839;
	Thu, 24 Dec 2026 06:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UyuVCOaN3wOD; Thu, 24 Dec 2026 06:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FC7380772
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095446;
	b=YlgDQuGgjlxLM/8TyJFtc2o1I66l/mV1K8YCGfPVkIrS0DkEONscM24orEzNTvMWi7ie
	 2rMbclj+e8fwf/Tnw3gp4OD7qHe0+X+4kBE9Nu/gHMhgjCgzAqV1qHaN2316E7h9zHchf
	 G6DuoAv+3DVbRjUuZJ5jKqNxreegbQp3CNk+TATFI9zqfHUtuIEGQ2sDJLf34lvIBbhA6
	 bz7hq9FB7ZsKjXP3EDUREzFsoChsrAdsu+sJ0kKFjtq0IGDALdt+nLD30i8b5p02b8id8
	 WdtLiijZUp0vfcvLNhNQUJUpIGYbJhGCaXR2nnzVxoFR6aoslnNhrQ4zhEXVMNVt9dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4MEb8K3/z8Khrl+fphKn3sBNRSEreKSV6BLE82Bgs6g=;
	b=JU5mKYFmtXPpomuskzDfq6XUMseQyYAms0Sa2RcfY/SazGtexQLNQ20zOQ3pay/pnSWr
	 6ry2fhzrz++2HLIjMpCDySbGNCbWLS/TlxH4YQqvcSTQZ/zYFtGWyg93LViSDlmEpYDOD
	 HObFkC4HGI3ZTckiyBeN4E4N2jlRWunKDPyOPYSW5+6UQQc0K24Z+b9fUNq9V19uHob+C
	 kb8Tdp0gSzoswURmxXEnl679r//JzOAxtZMsdojDfWBCCMdyP2QwO5p59LKygfJtjf17G
	 7djzMLQ7BuDZmSsryeWeCbyiuC4FmIedLAA5ig5tjVk94XzJnN5MF6MTydL/viAETaQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AkEx5nW0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095446;
	bh=4MEb8K3/z8Khrl+fphKn3sBNRSEreKSV6BLE82Bgs6g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pYNBwaZqZ+u3P3SsiNPCZs7qq4jmPDMUzgTxSwMFI4PlydAqpsEmUgkZwzJetIrA4
	 Fenuw7WY0ZUJfPljGOMRHpqN/3I4zAXoWyaO+ygRDCavnmCMhEaUjBo9VqIekIPluq
	 ITiK8g6vS8Xcaa4CkIsMPVht/jdTw4Z2kVLW2/0q7wJ4w7HNI2cBTlZM40KJMh7nmq
	 9JOSIhjJpWOHDa9NQ9XT9VrSl0hfCFXYrLnIWlt/gKekJn9GjbBj0IhehbUXIpzJwD
	 X6xsmuUcgLYOG+Z0FuZY6zbzjSdG3r7LQ6SAZ469tZefD0jqS9ENsBin8xNk1hKZi1
	 tALqbpev5M0jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FC7380772;
	Thu, 24 Dec 2026 06:57:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 456312A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 42FAE807A3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ya1WUGigIqUq for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5F7E58071B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AkEx5nW0
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5F7E58071B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gclLxIOKGiOfWgclOx6M1d; Thu, 24 Dec 2026 07:57:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095442; bh=eIyVOd/5uZXO//bccukb950koP4mI9mpIgVfh1TGjcA=;
 h=From:To:Subject:Date:MIME-Version;
 b=AkEx5nW0W77Y42A2qJa+Qr+cCAzlIUd6NeVEuw/uldYKVgHJZxr+Uizhe4fsG/Nxb
 GhEZVJEwSM21OU3YivTu87taVleVHVWIvbFZ1WiLSJ4iE5l5+CcMnDJcgVMqgYSfsj
 I72Q+zj87FkvIrZuHOSEUyANRHzbES2TPurkS3LXlyMFaQuB+QP723vshJXoBkH9YC
 4dQeeoS5rB301T+VdlIkYPzJ3zRB8h3ClU1xydu/aGReHZsR+kV4Pzcf/9fI4MhB/l
 u8zBnZkeX1LUD6bPaBVGiPTkVXSMWU3awS85/KnwHvDIK0zh60YF6T4wQgBf/zPaYE
 gGsvZo0y39nfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:57:16 +0100
Message-ID: <5de537c3c386089adb080112fe78204432eb91c6.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHdgpcNcbW1pNkayHtYvd51z0VbYDogf2Xht7zl9unsh6Memdvs5sXdIeST8R/6scS7udQOeJpd0d/ZJZAscjpU7L5OIxz1EjvOzSjJ3T/vQhjl8QznG
 7OXW04KHgyzCZCcNUTDY/zLYHuEOYVSalXJJvGw3/3UdSm8BLjqNAJa1kmsFJTqayaJn0pnjYGSzgd6gT4rSuyMd8uMW9RoHqUIDCXCdEcGhV9fldUDQuwPa
 kZ/fHY/JQmByNBiRpX68FOS74uFu3V4NZqdPZFrX9Go=
Subject: [Buildroot] [PATCH 14/21] package/sunxi-mali-utgard: fix the arm64
 wayland library dependencies
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The r6p2 arm64 wayland libMali.so is linked against libdrm.so.2 and
libffi.so.6, which the arm (32-bit) one is not:

  NEEDED libpthread.so.0 libdrm.so.2 libwayland-client.so.0
         libwayland-server.so.0 libffi.so.6 libm.so.6 libdl.so.2
         librt.so.1 libc.so.6

Nothing selects libdrm, and libffi.so.6 is gone since libffi 3.3,
Buildroot now providing libffi.so.8, so the library cannot be loaded:

  /usr/lib/libMali.so: error while loading shared libraries:
  libdrm.so.2: cannot open shared object file: No such file or directory

Select libdrm for it. The library uses no libffi symbol, so drop the
libffi.so.6 dependency with patchelf instead.

Fixes: 6fc32c5697c5 ("package/sunxi-mali-utgard: support the wayland driver")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sunxi-mali-utgard/Config.in            |  1 +
 package/sunxi-mali-utgard/sunxi-mali-utgard.mk | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/package/sunxi-mali-utgard/Config.in b/package/sunxi-mali-utgard/Config.in
index 49da7e5721..24deafa057 100644
--- a/package/sunxi-mali-utgard/Config.in
+++ b/package/sunxi-mali-utgard/Config.in
@@ -54,6 +54,7 @@ config BR2_PACKAGE_SUNXI_MALI_UTGARD_WAYLAND
 	bool "wayland"
 	depends on BR2_PACKAGE_SUNXI_MALI_UTGARD_R6P2
 	select BR2_PACKAGE_HAS_LIBGBM
+	select BR2_PACKAGE_LIBDRM if BR2_aarch64
 	select BR2_PACKAGE_WAYLAND
 
 comment "wayland support requires version r6p2"
diff --git a/package/sunxi-mali-utgard/sunxi-mali-utgard.mk b/package/sunxi-mali-utgard/sunxi-mali-utgard.mk
index cd03ad62f7..527889f2bd 100644
--- a/package/sunxi-mali-utgard/sunxi-mali-utgard.mk
+++ b/package/sunxi-mali-utgard/sunxi-mali-utgard.mk
@@ -45,6 +45,18 @@ define SUNXI_MALI_UTGARD_INSTALL_FIXUP_STAGING_PC_FILES
 endef
 SUNXI_MALI_UTGARD_POST_INSTALL_TARGET_HOOKS += SUNXI_MALI_UTGARD_INSTALL_FIXUP_STAGING_PC_FILES
 SUNXI_MALI_UTGARD_DEPENDENCIES += wayland
+
+ifeq ($(BR2_aarch64),y)
+SUNXI_MALI_UTGARD_DEPENDENCIES += host-patchelf libdrm
+
+# The arm64 wayland library is linked against libdrm.so.2 and
+# libffi.so.6, but Buildroot provides libffi.so.8 only. No libffi
+# symbol is used by the library, so drop that dependency.
+define SUNXI_MALI_UTGARD_BUILD_CMDS
+	$(HOST_DIR)/bin/patchelf --remove-needed libffi.so.6 \
+		$(@D)/$(SUNXI_MALI_UTGARD_REV)/$(SUNXI_MALI_UTGARD_ARCH)/$(SUNXI_MALI_UTGARD_PLATFORM)/libMali.so
+endef
+endif
 endif
 
 define SUNXI_MALI_UTGARD_INSTALL_TARGET_CMDS
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
