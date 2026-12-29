Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77610606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pECniHUB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ouq51odG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52F93606EB;
	Tue, 29 Dec 2026 14:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WCH_JG26MH81; Tue, 29 Dec 2026 14:24:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 41D0B606C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554296;
	b=csF66+iv4jZpw6bX01YMV+258qJDR3A/yj4wa1ymwP/tiyiVM39JHpGECf/20X3GyMOA
	 cB0/kstw72ocnz7zzYPCS3IGPPyLM+/KZhzjrs5k7BuzJKSKO9UOBdnuDrFD+exGPvVoF
	 rVuyflc1U/meoRN91Lb0MWSz/Dal3Gh8p7Pie4s6ozP7eNC0yCv9I5dyY6xWtIR8JYhiB
	 Y93wjnrLOvOho5Aj1q6A1dXp60ZtjIA1uO3nl12wDLDB2i46sN11GVt0TXqYVOK/GFVnt
	 CAZjSbq7PfYQW0jpK27jqwjXxAg3DRFRb52olW57OlVv+zTjLp6f8Op8KEYCjNBTJkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fK0KiCtBLS8HdiEK+jwSUfp0M7kIHOn3V0L2RCgd6o4=;
	b=KxJmetJCe1iTDSDK2woWePjrc7wYq0eO5+pTJ/DAoDHicH/6lLRSueBYcOsZSTP6wWeT
	 48J0CIgRoeBNOXrX64NetIyNWK4XgOOJMbsN6Wtscd/IHRN27UQsq1yNiJBfP8jft1vZ1
	 BAl/jU1ETLoCemdKwDHeCzfIl6yfRtt/XGM0HZo+U6w5gYOFmw4/BXTJtx5TXf6s1bp/X
	 q7HHpTuyEfMDU72DXD4yyytY9AZKc0S5M0+6Ije+mSCnaa9jj228wF36Qc+qFyObRHtka
	 ysuRCwJtJIBTYq93uouAO/hpQREjcUBGqr/kC8oj2W0M3IwZT/dPIbERqcFKVsz72ag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ouq51odG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554296;
	bh=fK0KiCtBLS8HdiEK+jwSUfp0M7kIHOn3V0L2RCgd6o4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=pECniHUBAd8HXZJJhOdiazWTyzfQzFb6Oj1OussuvSS5lmuIw29qa2FcOFFd2yCBI
	 fkHqRHUr7DnY102P2WB63lZ1/gDUR9CUzO+BhCpAur4a9gamCg3PCVAIQQoad/Yr1D
	 nuQZwltRt/73Ntg4ikAHpHV9vlZQXT2ShzR0J5vJ/dSBJh5yca/CXRtwfByRUoUp+8
	 o5NO41OEK5IgCAHMe5ykQGbvLuob0CTzKCZXbsJBW9cU1W0cZdiRh14fULs4No27qI
	 rVjewjro/0vnt1mMfa5bLaiDOzn81lOraLGzorhaziS7qGfv06TfBE/NlX2/bffFc2
	 UrYYWzvdzivGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41D0B606C1;
	Tue, 29 Dec 2026 14:24:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 84E4943
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:24:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 76C27606BF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:24:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_pKhUOMXwWo for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:24:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 79EB66069C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ouq51odG
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 79EB66069C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:24:53 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso3812436f8f.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554291; x=1799159091; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VHHERhvjLyP4rPerGWzkufY33GI4838lsLr5Gk/P/G0=;
 b=Ouq51odGRJb7nbi2We1XxKuzYjPIkqLCUZOIRK8vUPF3byJj7hQ0iGjOCz2fpOqGxY
 N7jutz3FDvS+iilw02FaAgovO9h2hUV4ouU+sXA9wTc7R01aPixPnq6G/FcTLBh7f4oD
 yyXgMsRg1BYPjlJLkhNnfFM7wlSLYKDjI7HDwe8fNMbDRRFuqASJhUNCn8cf3gpOGPjC
 4/NTnt+vuSxaqskUuKnKvXIpoxp28J3v6FTpeNytl3eSMulOiEEiqDzx5ky7JKQSNOaa
 dJlgHCrNFo0ir9GyMK0/fQ+bdkudDEGKOC5aQQDTsntKFhYvmpkuUDc/7Ze68mDMEYrR
 46/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554291; x=1799159091;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VHHERhvjLyP4rPerGWzkufY33GI4838lsLr5Gk/P/G0=;
 b=E4B6RCWkxyFwqYOr2iEo+rfhHJcAEb8Qa9fAcgNGOfQzbBVcG6xSiI69eK9KRyDzSe
 LCutMp3Z+BJOSwJuRtPKzJC1UtXLIecQBdERS3D+eWQnaxiGZR/GlSZ6UQ2cHiGwxsKr
 Tgt2s1QDfQimu1aC8RAA2+imQY1CIqUlO9fvhimZaCo1SZwFc/NXUOHWRiFYWcQ2cFb0
 R7HndN/A3SOBT7DmQzHNTd1CZkYEG70IYQkDgTExUWL0eGm2o3Bip8bue4FRqJjiNfef
 0bpAQ5jP9jHj8qrYM6xpNoiQgZ3TPUvRGc/E0OR7zwfRqrminnxEDuKUalHL59jkLp6A
 Srpw==
X-Gm-Message-State: AB4q+uF9SMWcQV0W6jneawFdfywvLaZ4exSa+u6IuZcUhBcL+eb3GUD0
 XRTx4hfT6MLm/j3KngynjUGdyb8eZlzK293TIKn7OoEPbO/LxC2WGZ/RFwT8doQK
X-Gm-Gg: AZFdTZf6OZ+cWB5CNtZ2gqEWTiIxPAue630Gc5veCAKrt77HaEm+8BRD1su+DbFx/39
 gVj1RLBn/QZFxBznBNOFKcsz37xmC8guBLbv2/T3NtD5qe0TvdUq4uV1ZZvU41XvNmoAhuG4q3J
 H4gBQ4931n/hPUtzDwDfbOb28uQJ+G4tOjhOuY/0/YAfwsLmyxWwu+ccf8dnqA35HvQQhpvW92d
 9Mgc3HFGlN8DdGFgI0vMWI1oOpBfNAzs6gGfBameFbcJlzg8eLEh7V9QLJnXtdp8+crU1DYO3+1
 SwZ4CRPos0rnffclOk2JkToGsWCXSSlxx36lCIOqC4DijzUjhHeBYZIjWnLx6rLZ803GVXHvMMn
 yyVpJw98RVvJgsr0q0iJzgLZu2c+84xGQ+7v0QPrL3XWrgV3fnxbCLBlaKQDZ6b5I2L8vn1T4jb
 eIkUJptljWw5ut+uW3a5Va/UUJDoya2leoZaNW3bX9uNLId573QymVrbWhnGicQOn6n67hNODHW
 ySCaddXNEoC97IgLw1/YNyUiL38ptkVvBFzb0sEP5gzm+7jYxtifd+K+TVi0XgXimos6EO6x90J
 1z11ie40xHPFLVaeNynu58a6IixpI5Fbq9nEDRaQFPa2tCaAod6UACHbAG9snZfkq8VtYMPn
X-Received: by 2002:a05:600c:3b82:b0:4bd:d2be:c872 with SMTP id
 5b1f17b1804b1-4bdd2becc36mr401703465e9.0.1798554291051; 
 Tue, 29 Dec 2026 06:24:51 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm103335515e9.14.2026.12.29.06.24.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:24:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:24:49 +0100
Message-ID: <20261229142449.567346-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libcurl: set wolfSSL CA bundle
 conditionally
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libcurl with wolfSSL always has a default CA bundle. When the
ca-certificates package is not selected, the file does not exist, and
the programs that set only their own CA directory fail:

  curl: (77) error setting certificate verify locations:
  CAfile: /etc/ssl/certs/ca-certificates.crt CApath: /etc/my-certs

Pass the path of the bundle only when ca-certificates is selected, as
already done for GnuTLS and mbedTLS.

Fixes: b4d301c641 ("package/libcurl: fix missing CA bundle when wolfssl is SSL/TLS provider")

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/libcurl/libcurl.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/libcurl/libcurl.mk b/package/libcurl/libcurl.mk
index fad83f035b..77f1cc4af1 100644
--- a/package/libcurl/libcurl.mk
+++ b/package/libcurl/libcurl.mk
@@ -85,7 +85,9 @@ endif
 
 ifeq ($(BR2_PACKAGE_LIBCURL_WOLFSSL),y)
 LIBCURL_CONF_OPTS += --with-wolfssl=$(STAGING_DIR)/usr
+ifeq ($(BR2_PACKAGE_CA_CERTIFICATES),y)
 LIBCURL_CONF_OPTS += --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt
+endif
 LIBCURL_DEPENDENCIES += wolfssl
 else
 LIBCURL_CONF_OPTS += --without-wolfssl
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
