Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED156606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i2fJisl0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJxocWJs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF09A405D8;
	Sat, 26 Dec 2026 12:09:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z68B7TuW1N51; Sat, 26 Dec 2026 12:09:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA3DE40604
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798286971;
	b=EFHu/Du6OfNCTlhUTq9NoPdpRMGxZR4Otmp+cLo52eQsWktdBPqQbf2rhdXUomnS6IaP
	 CaqoWhUaQaUo+nyzPxvcRLlllgvaGcibOQwsy5lF7NC/3r1YYlkmLrjhEfgfNAxnhVprD
	 DilhmNak2XnDvTZV3L1AnpdicSwVUyJ4M3EcW13cNpDUHHUvlKH+Ojs3Nr8LY1zY6stxX
	 fxHXULWFF8a4RQuejp+6soUNigFnxDfmUxXt8iPy1MYl1hliej7SDAsnJPSWDOdvIhjtz
	 dltEA49oHAyTyn9EiAj4d/7oRQSce9kqs40+z+htxpF7Qo4+68tIE8WaKAaRGs4lg2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798286971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eT93MxIPSOdjD3Aja2b9HL3YXyCGX286YWv2sQLh1Zs=;
	b=jdprdEeDsdvJjwMk6wOVLD8SNpQ4lpeqixYLAFkb4hBUOsViuIZNgmB4EzOSJbBq7xyC
	 d8IFjnxx0gDLjuNKlcXyIdlqUAPIRRJCgLXYmpuoZ87bA1PrJvyN8RQy46kLcl3vGVQBF
	 4AnknZK+SbQ+KexBFcKjYjauQCIwefyQfylmALwHylqCcQlxaJTnenTJWDvxmTmUyzf3I
	 v0wEa8w3J2bTbvF2Ix1VmYdM57zgTxWWWgLT3czkmmqg1sIueXXGce1uFSOVYuqAXZrKx
	 BXU24WaRfYFsxmPBSQbd4/I/Dj/5UCqNRmAmOwMG6GXmAWYNFLBZVpQUkscxtv7iznA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJxocWJs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798286970;
	bh=eT93MxIPSOdjD3Aja2b9HL3YXyCGX286YWv2sQLh1Zs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=i2fJisl0kxCYQyQVyq5N5o34lx6jDLE9bdWQfZU69Yxfw+DdY/w5aIp20Qfkg9FDw
	 iYQRGBlO6CzDvb/Zc/m6SzOQ8ldZ66XErve5gWWKxVLthgqzUwzTwBOtTDxX7fZW1Z
	 0gZXug5bqXjyvNOzZBsJhLb0r7eLslFrRnOn47KOpmH6e4UqWWkALCgp9rQLk2S1tA
	 /OELSPkLp2x17uhZ4FDldX+8U89g7Yq7Y4UiiO/I/7y6pfjfsYThlRucroEetKX6FH
	 r7g2IW47/X8VKuL7Ov8+xxWy3YJngjVb2Eiwhy9GECdYyQLFHSaveO1sCWa96OganA
	 7Li79kzog7ZSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA3DE40604;
	Sat, 26 Dec 2026 12:09:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 973B875
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:09:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D22540604
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:09:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y2NcS1GKrsjz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5B3F4405D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hJxocWJs
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5B3F4405D8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:09:27 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso34000425e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 04:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798286966; x=1798891766; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1K7GSoPQAMz6t/x/vkVVB28SQGDXL6NNILAkeRzm8NM=;
 b=hJxocWJsQ7dpJejqBJOYJjrI6WATuCCtjWqUhSET3Sxbh3HHeloLIVg/gwwGZbtjkT
 T0L46sldACxNn0m/UAFpVp5EDrUnd+7awvsnhP9cb3Zc5qCHzq3uGcUXfucJk3RdBJnM
 Cmmu5QNAO0Ngqnu1cDllKllSVuGbRpC9eLUBj1xborE30On3S+Z4F/kirDsoobkqvqQC
 BCTMupoweqIPJMSk5h3Mij5yvZIqr4MiqduuLLHRjZTPZ78rjCiylVFYJ3yVzrT4ORPn
 35WRwD0y8fdthdVkyxpLyXHX9q+WzaC2Oh4YnxcDJWPXbq7SoB7ZZnHrkIG8ghZf26a4
 /dXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798286966; x=1798891766;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1K7GSoPQAMz6t/x/vkVVB28SQGDXL6NNILAkeRzm8NM=;
 b=gjEyJut1h1h56KLSqCbkBKsLxdLfn4prR+LjGIwLgkEWsMg7kRb41ZUEVu3NfkWiuN
 VbWWYpCVrycbGcPEJfCOgk2VXKqgkErMQLNZZayB4gZDihYDSwEiU5H1rIGllueVT5En
 ZVQk944mvP/3kb9sHSJyo7H5OMagd6UrGBEFV1gnA+OXaQnGPkfvnHdURj3nMvQ43VKK
 81C+sukNB0abJYwDcelaVoU24XBJ2XHcNXhSZWrHd2K/CD0cW6e0e4j2yM4emdqa7TB/
 XKdmJ3RXyu1eF1RgurWEPoyvhL29ZJr8tGCw8YnZ6uun8vMYlGmmtyvYptIpv9uNYzqx
 wdXg==
X-Gm-Message-State: AB4q+uFrHpvbwL9MI0VZekosqHZupviy4mzMuT+9AvpFg1xPNFd+d/ry
 28DHQOk1i55Ufvz9mRyvG9iKUU47RzEv+69Yq/CnSDB1hGzwTB4fjlPiCEfd0AV89Zw=
X-Gm-Gg: AZFdTZe0ZBpDaOhN/IcuKum2wWjzVVL0Rawqu5eXNiQX8GOlS0ORLV8kNSDEcud9hrB
 YRuXdcyIvYEA9BCRHA7BatFOa1FN70iP9Ojr79gRb+u22KaKpJrzaTN18PYEfIHMU5etbQeqFvH
 O+KguHkWxkA/imx+prCnqWaRsVfE15+d7GlDFwoRWCq6K2ogwiYifUyrn7FDX8WO2E1/atHd+XV
 SudOSVRHScxVeLP8w+Nx2lvqo9S7GLumM7Seo+VoZFEjQdSS6yQ944Cml8tdCZpnDtUl8sFMy7J
 vhlGok0USF+mgiS9emURKMn4YQ8RZsNoBOvxPcHmrsdCEyPCSINtygpdPzB5m5xAnyyA5c33gzS
 4kqTkDQPgkdYMPWWli+RYD+kfv/ARLYkQfDmYsk4WqstTnqswu/JihLZiAToBaXmZbZozgfwQNW
 pON9+/TD3HL4Inw0O4yTkHPp1HPAH4bxQ30oNGRel3zVJnMtV4QwtxLXBCUa3J0Ii0zzGk6VwQg
 47qkRGakWOuGf0WkQrqpgWfV6IE5kzAZ0MnXd+/o9+D4SDo6ulEiT0aug7kL/qfgD3cpLNXKIbH
 iV+lV9S6vfzoio0gI1vUD/x7igeQXoWInxVSphFB4kPk7JRnI7sCl2oro6PTPl14VrzJQa8ZCpz
 qoADKKV+fTzQKEYwUXtEmB5RcRUjfPblOB3JcRfknP+qXAEN0u0QYvfMps77PBFtPqREqtY3t25
 PjkuqGhP9vfXTuITuSSotR2qJh4TyQ5kS9bEvaZJYDcpTl0KE1l6JlwVK7Temr8I2vNwQCmNjEp
 T8=
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id
 5b1f17b1804b1-4bdcf8976abmr186637555e9.13.1798286966004; 
 Sat, 26 Dec 2026 04:09:26 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-bcec-8e5f-47e5-7dd6.ipv6.o2.cz.
 [2a00:1028:8388:a84e:bcec:8e5f:47e5:7dd6])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a8f0sm464404455e9.12.2026.12.26.04.09.25
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 04:09:25 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Martin Bark <martin@barkynet.com>
Date: Sat, 26 Dec 2026 13:09:23 +0100
Message-ID: <20261226120923.83918-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/ca-certificates: bump to 20261130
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The new version has the Mozilla root bundle 2.92. Compared to the
current version, "emSign Root CA - C1" and "emSign ECC Root CA - C3"
are no longer installed, because Mozilla removed them in NSS
3.131.1 [1].

Changelog: https://salsa.debian.org/debian/ca-certificates/-/blob/119d1606814d776252a25e35624cec0ae4627955/debian/changelog

[1] https://source.firefox.dev/docs/security/nss/releases/nss_3_131_1.html

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 package/ca-certificates/ca-certificates.hash | 2 +-
 package/ca-certificates/ca-certificates.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/ca-certificates/ca-certificates.hash b/package/ca-certificates/ca-certificates.hash
index 6ec824836f..407a680f6c 100644
--- a/package/ca-certificates/ca-certificates.hash
+++ b/package/ca-certificates/ca-certificates.hash
@@ -1,4 +1,4 @@
 # hashes from: $(CA_CERTIFICATES_SITE)/ca-certificates_$(CA_CERTIFICATES_VERSION).dsc :
-sha256  914416a1e44a25733aff51092fe4e27fdec1c9f6e8d1db0b8364922486153134  ca-certificates_20260816+nmu1.tar.xz
+sha256  d469c8dd18e7a86ea8eb2a6ec15b7febdcc7aaf97793dcb63b4ceecb3e9a6e20  ca-certificates_20261130.tar.xz
 # Locally computed
 sha256  1ae033c4679e4440848d2fcf6bc8e57d4da2644662775f401e2fede57862674c  debian/copyright
diff --git a/package/ca-certificates/ca-certificates.mk b/package/ca-certificates/ca-certificates.mk
index 64dbf29dae..18c36fb0f6 100644
--- a/package/ca-certificates/ca-certificates.mk
+++ b/package/ca-certificates/ca-certificates.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-CA_CERTIFICATES_VERSION = 20260816+nmu1
+CA_CERTIFICATES_VERSION = 20261130
 CA_CERTIFICATES_SOURCE = ca-certificates_$(CA_CERTIFICATES_VERSION).tar.xz
-CA_CERTIFICATES_SITE = https://snapshot.debian.org/archive/debian/20261020T202723Z/pool/main/c/ca-certificates
+CA_CERTIFICATES_SITE = https://snapshot.debian.org/archive/debian/20261130T143322Z/pool/main/c/ca-certificates
 CA_CERTIFICATES_DEPENDENCIES = host-openssl host-python3
 HOST_CA_CERTIFICATES_DEPENDENCIES = host-openssl host-python3
 CA_CERTIFICATES_LICENSE = GPL-2.0+ (script), MPL-2.0 (data)
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
