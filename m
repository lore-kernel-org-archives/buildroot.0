Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A42C606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U1g5Xhem;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=brTq4gzA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA65040B40;
	Thu, 10 Dec 2026 18:33:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ej5mdbApSS2g; Thu, 10 Dec 2026 18:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AB6140ADB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796927616;
	b=Aq8pGF3WBokwRRF1WZ13tVuXt3L0/yo9dxds7hAuVP3cP0Y42yWy7dTZJS04eUhSFMr7
	 RyYKKTd2ECs0NBS0ixh7pYavCR02OhI3JVWXii6fEsZ6rJC4Bq159Uj4e3HBeXyezzwOe
	 yeddTD0L3jJuALKxU5tneD7gqDiKoESa6/vcovzmTaPrzetGHLO+fk3Wmppq/tYiAJF6q
	 YMXf5Qlckm56xisz0DreLrwY1xtTDvOnKJva8wyE44l8taMngjwwXzAS7Vgw9HSe9WRza
	 QlorStLAd7zsxFL5XDougrm3a1ZnQHZSaBFDnFqzBT2PnAaTNNvOdjeLNhWFYTQHKrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796927616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IXFVOyjlJHIjQott0T5j5+xEfRksRtFc76ISU1gVEhk=;
	b=g5b/NSiHZY+5ihzhqy2P20Qdc93BBrTQn0MJMMy3CEiQ9rk8cvHZSOrscsboM02Z/KeE
	 iVcsu/NmFSa0xCuMqapAwop7t+dAsI3sIQv008YcR5o5gJALN4T6He3OToG/RxNZwvwWg
	 4CwZ4tAbmwdoGEIESnxZp9IOOUT7UcuQlTxPAePN042boJkXJJHhsuZYkYSAQ64m83YPS
	 QsbgkGKYo9Z6Rwtkp8TRD9bhGD9PbhI+McNezzU9/x/fUv6hk1f8uTy0CrDUGJJikwzmY
	 O07UAnJXGm49qIOhm9GhZ72twHL/rEFSBdbHFT4XVRQrHKhK+Go4TyyKnS6a9Sv93DA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796927616;
	bh=IXFVOyjlJHIjQott0T5j5+xEfRksRtFc76ISU1gVEhk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U1g5XhemCCDVHmG81Bx3CVgyKKE+m54f+k2SDailGtS9w6KXuYmLyhw2Q2L8GGi/M
	 wtbzk0s0FKOsbqxS1ezl0B8RStMUdTAZEotixOcVDTCJEYeS5IJyBqlr0kwu1gG3F6
	 ru3kSc2ZOBRV4r2kVu1NTHDGLwtuy6XslhzAOg3iJOJdpWAhmZQIvoRaJDgrsKz2zC
	 jZeWn/SEapwredlC4OQXtCtOtSiU3NZPoLFTxUnUwvd4vksZLjKv3+sAnnubx0CvSi
	 jEtkwGy89Hz2xRm4Im/WL/cGZptr8FMQZcFQFE+E2z+8aCO8lZs1bCJ3mUHBb9qoEf
	 3j/hVhgpIVUOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5AB6140ADB;
	Thu, 10 Dec 2026 18:33:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 006D536A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:33:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD2BC60671
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:33:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kwlZBK9JxdOQ for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:33:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BE1B06066C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=brTq4gzA
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BE1B06066C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:33:30 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bixLxCdIrFYYXbixLx5aiF; Thu, 10 Dec 2026 19:33:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796927607; bh=QYhruv+L/QPwaxbFAMNOyAbnVWACojLduPyiDfdDXn4=;
 h=From:To:Subject:Date:MIME-Version;
 b=brTq4gzAgDJYRh+WgIn9D0KyRasf8IAXi6x4NkpwUTSQRrPlvwnyH1XXBzr71M7hA
 3v1+pSFdeTmGk4MFDqPIoNCgvr0QHFif7QpqsEMCI9q/Pe43GyQ6Cmf3I+C97yNMRl
 vTRB2C1qSPWNdZh4CAtZ1dCLC6Vae89UJJ/PyJIV5VecY4zPwI9eMoLh7JZ2EmlLap
 t0fOVkzNgERAwT4ufSrniNd+jZJwlqHql5KRkE89GzZkUF3Pt4Qak/zhIiyKU/+NZf
 4jZVYJ6Eyn4X2vUOEQIhcOvxOa8HMnHa9LVZN50fCIWH/87EuRsDMwcud5PrBVrd1L
 r/uGWA0EWl6qw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 19:33:27 +0100
Message-ID: <20261210183327.3851618-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250404095000.2957868-1-br015@umbiko.net>
References: <20250404095000.2957868-1-br015@umbiko.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJtsEK9+3xhpqepPflZOaRhmmVSWuN67BDD9ZW67qK6kyOQMQXgbW3LJrptBICML3UyhPhf3R+411aeBAgb1aBVZMFt9xQ4l2wgiwLEVpHvboKw3yoIX
 wG8haQ5gAKDZgJ4Kg4rJqerqpRpgAvZgGNfEjsvK/xpRuE6DuD0aWQoV3NZ0WV6DiCFXYmkbxepsewAgeFUv2gqVCSlo96f5cPMLg2TaMktrWB1FPKWbaGSy
Subject: [Buildroot] [PATCH v2] package/libgcrypt: fix static build with
 LibreSSL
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

From: Andreas Ziegler <br015@umbiko.net>

Since LibreSSL 3.8.x, its libcrypto defines global sha3_update() and
sha3_final() functions in crypto/sha/sha3.c. libgcrypt has global
functions with the same names in random/jitterentropy-sha3.c, which it
builds into rndjent.o for its jitter entropy source. rndjent.c defines
JENT_PRIVATE_COMPILE to make the jitterentropy functions static, but
the sha3 ones don't use that marker and still leak into libgcrypt.a.

With BR2_STATIC_LIBS=y, a package linking both libraries, like mpd with
qobuz support, then fails:

  rndjent.c:(.text+0x3186): multiple definition of `sha3_update'
  rndjent.c:(.text+0x32fd): multiple definition of `sha3_final'

Disable libgcrypt's jitter entropy source in that case, so these
functions are not built at all. libgcrypt's RNG still gets its entropy
from getrandom(), and LibreSSL stays selectable.

Fixes: https://autobuild.buildroot.org/results/ea5621b044c14aad51384cf164695e026dfc2586
Fixes: 21eca49ed5 ("package/libressl: bump to version 3.8.2")

Signed-off-by: Andreas Ziegler <br015@umbiko.net>
[Giulio: changed patch approach by building libgcrypt without the jitter
 entropy source]
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
I've reworked the patch myself since address br015@umbiko.net keeps
bouncing.

Changes v1 -> v2 (Giulio Benetti):
- instead of preventing the selection of LibreSSL, build libgcrypt
  without its jitter entropy source when LibreSSL is used in a static
  build, as suggested in the v1 review
- subject changed accordingly (v1 was "package/openssl: static build
  w/ libgcrypt: prevent selection of libressl"):
  https://patchwork.buildroot.org/project/buildroot/patch/20250404095000.2957868-1-br015@umbiko.net/

 package/libgcrypt/libgcrypt.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/libgcrypt/libgcrypt.mk b/package/libgcrypt/libgcrypt.mk
index a49897fd4f..1fe3e0326c 100644
--- a/package/libgcrypt/libgcrypt.mk
+++ b/package/libgcrypt/libgcrypt.mk
@@ -32,6 +32,13 @@ ifeq ($(BR2_ARM_INSTRUCTIONS_THUMB),y)
 LIBGCRYPT_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -marm"
 endif
 
+# libgcrypt's jitter entropy code and LibreSSL both define global
+# sha3_update() and sha3_final(), which clash when both are linked
+# statically
+ifeq ($(BR2_STATIC_LIBS)$(BR2_PACKAGE_LIBRESSL),yy)
+LIBGCRYPT_CONF_OPTS += --disable-jent-support
+endif
+
 HOST_LIBGCRYPT_DEPENDENCIES = host-libgpg-error
 HOST_LIBGCRYPT_CONF_OPTS = \
 	--disable-tests \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
