Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21F2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cpmZZeUt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AI9CKD4Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA8E940CD8;
	Thu, 24 Dec 2026 06:56:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SV4_dqw6wGIA; Thu, 24 Dec 2026 06:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CEEAB40CFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095401;
	b=aZdyF9GZ5NEgilbjXfRzs22LZdjveOZKtDeJnDkSoUxLz4rrvAgSjvfMGndRnrDUiLXO
	 BUjlOG/hfYmjhOAyqBcushujgNqZQrT/SnCsvpN3NoAXVh5z00MkGvGyB3SdK5T/6AUC0
	 Ink5ccXfBEUsi1MD7cPFkB17EWpn/8tUmqUfNCl1RSSls0a7q2yNO1aGW11PO1KRuzJ5F
	 EVwicSY8nDfETUskDtY9pH7ikMO2aCujF1w/0Sd0posvX0dnLyoLTjH9Mv46T4VfVhBws
	 m/TqLNr7XMHttgIvQvfcHcnOAbbNqBc+HZEcUMW8NSQAseFLFbQsN5d7OCpT7Tpjf4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=b+8Vp9HEvWgeovFd/IOtCK9W5BEiOWbeaCBdFYQUBv8=;
	b=FjJX5RQDAaNS9+gpskY3I9+sRDb3ceDOy+jaDPD2HXmjeYfDRj3SabbZwTLfGMrGWRuc
	 NnUMgcpnKuxWOg/OrV7Hb55PjsPo5YVt8aqz8rhhf0ZGdooti7Kjm/TZANsoVvYIe9pL+
	 AdpZ5XAct/cM4rZTFP4DALzKev0re4RaOkCd+0OHNNTisOwMmCLGO5uEcH1pPa+nyBSTK
	 DXUqA+q6C9PiEffHA+GnY89fK1cdtG9VU1Z81jewNn1hiW4hl1V+QjDmy05/csMm+dhVK
	 6zOFey+2Aqf0dLQ2CvHrYxPaMlBGr42LHTtcNRhX4o9Usron7jSbMueL8S1QMWuIiRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095400;
	bh=b+8Vp9HEvWgeovFd/IOtCK9W5BEiOWbeaCBdFYQUBv8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cpmZZeUtP6ugVpPeEoUzwqbEPhjajBSnbFAopPUXZAFnYeoRDYkH6rZ/BXRYu3dM7
	 2RfTtKwgaN1qtklbB4ofIlYVhGWA9/doI/erytzWRk8OPlj/j5PHA2RQ9oi/AF78Q8
	 kn7CZZYB6aEtskkfxTf+xoJTViIo8kqjYy0zHV0DnAG3hoflWzisCony5sJbWOslrD
	 O9Z+h4nfqfedsp11ewbEQlD0I8DVFhBUIWbBohfiApyzPNQHecOIiLZobGhxjk3hKx
	 bHnOJD5uKvKkN7Oj86DBKhYIiZy1a8pChwahMloqR5pHvc6pfwssKVB0jnMByWpbJD
	 qvh94GjqmIoGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEEAB40CFA;
	Thu, 24 Dec 2026 06:56:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 529262A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 35F89401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bbLWH6_7kchU for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4F43D4008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=AI9CKD4Y
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4F43D4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckVxINK7iOfWgckXx6LQl; Thu, 24 Dec 2026 07:56:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095389; bh=zQmVqWD8n1UmeTS81kLvlsB4N3UMsxBsBqUStYlGbgk=;
 h=From:To:Subject:Date:MIME-Version;
 b=AI9CKD4YnTrpS5bnvDezXnUndww3D8mgvNxjju7aBJbA70UqL78yP3QWBCAhyjSIO
 azW35miKUswbGB9Lk9c6557nip1XPG32dUxnWn7WrWZSZvWABke8z3APdLxGGYGazj
 yQ+wQY4r3v4iiMhHRjSzbW/FExc8AsFnEO7dr8/JY8CTaOEgzDAkuC97eNZkmOLlxC
 D3mjEt4a5ixkAe4bM1brtgyGnelPr/7jCMniSyO/DXwl7ymK692WP2GQAxwCWEEDX6
 fFZgNwdYxziAKkxjWvrIuuO+2y6wgoOrqMqLS737X8mJBwni6aJe/GZURtLYUv/esu
 SS+CJqsxWNipA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:56:23 +0100
Message-ID: <83b6b40fcb5362857c1da2f6ebbf21079972785b.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKoyGFl1K3Xadv5SIr2gLk4MpX4WBj7byMJwUy5KFrvWgKUOuevglcni7xyPN0IwH6692+Iadmoyo8hxFEk0yogY8dwOHaGH6KPONxTyqT/a3Fi9vPn1
 GKw/PnWoTKMINRMijhPNKuNEZjisn97nlwxjyJnp1kW98z/cf+trI7LssUoYkcM6HhGyaxST9JRr+TcV7awhxS350VfosRUgSDIB2vLmMJ8yu6zfoTOkwQoT
 1aVbT5JFqXNBGQqSvNJAz8MGr/MVcpT9LZIZVkrxp+0=
Subject: [Buildroot] [PATCH 04/21] package/mali-driver: bump to version
 2026-12-17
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes since version 2026-04-03:
- fix build failure with Linux >= 5.10.266 and < 5.11
- fix shrinkers registration with Linux >= 6.7: they were refused by
  the kernel ("Must use shrinker_alloc() to dynamically allocate the
  shrinker") and freed with a pointer that was never allocated
- fix workqueue warning with Linux >= 7.2: alloc_workqueue() warns
  with a backtrace if a workqueue is neither WQ_PERCPU nor WQ_UNBOUND
- fix workqueue name longer than WQ_NAME_LEN
- fix mmap() failure with EOVERFLOW on 32-bit kernels, that made
  eglInitialize() of the Mali libraries fail on 32-bit ARM
- add devfreq support, so the GPU clock follows the load and can be
  changed through the devfreq governors
- fix the context creation with 52-bit VA arm64 kernels (the default
  of recent kernels), that made libmali fail with "Failed creating base
  context during opening of kernel driver."
- lower the GPU clock around power domain transitions, that made the
  Rockchip PX30 fail to power the GPU domain up ("failed to get ack on
  domain 'gpu'") and panic with an SError at high operating points

https://github.com/bootlin/mali-driver/compare/fd0865346db356f08295df49f96ce0df47ccdd2f...ecf838f4e6a6047ab4c3df1d67d67c3f2a4a79aa

Tested on a Rockchip PX30 EVB (Mali-G31) with Linux 7.3.9, the rxp0
library, glmark2 and the GPU clock pinned at 480 MHz.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/mali-driver/mali-driver.hash | 2 +-
 package/mali-driver/mali-driver.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/mali-driver/mali-driver.hash b/package/mali-driver/mali-driver.hash
index 38fe03f459..d3ea48e422 100644
--- a/package/mali-driver/mali-driver.hash
+++ b/package/mali-driver/mali-driver.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  12623376da6c8a92c5bbbf5e71d8a61f5b88a0c68a17a0dfda26fb64af2fe00e  mali-driver-fd0865346db356f08295df49f96ce0df47ccdd2f.tar.gz
+sha256  a4c04cb6c43a46f6a6566fbbae03e7b94b8554f01d2d07535d7a9d1eb81f2856  mali-driver-ecf838f4e6a6047ab4c3df1d67d67c3f2a4a79aa.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE
diff --git a/package/mali-driver/mali-driver.mk b/package/mali-driver/mali-driver.mk
index 9fde901bbd..76430c3026 100644
--- a/package/mali-driver/mali-driver.mk
+++ b/package/mali-driver/mali-driver.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MALI_DRIVER_VERSION = fd0865346db356f08295df49f96ce0df47ccdd2f
+MALI_DRIVER_VERSION = ecf838f4e6a6047ab4c3df1d67d67c3f2a4a79aa
 MALI_DRIVER_SITE = $(call github,bootlin,mali-driver,$(MALI_DRIVER_VERSION))
 MALI_DRIVER_DEPENDENCIES = linux
 MALI_DRIVER_LICENSE = GPL-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
