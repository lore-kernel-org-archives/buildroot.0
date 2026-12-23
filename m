Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B85E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=smF2T/nb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kcwrXZtV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A1DF40B3B;
	Wed, 23 Dec 2026 10:19:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j2xX45f7U-Da; Wed, 23 Dec 2026 10:19:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 58ADF40B1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021158;
	b=GnaAV0b3ibyE2ODioaOEjs9duwaLYUAKQO3sNW3KilESBnG3UI0pMOoMOPV+0pWLqXaK
	 jv8zme9Gln0xfkmm3/tOqq1rNULyQ5b5wVbwcgIi0POXIfXuFTb/Ou9c1lIlPzLF61cVK
	 Nq6zPCGSU3qqzQ6Z/Xih4PEv+tfi+AUiTMcEEb7XvFcmT7gw2l5l8SJ1mEx+XcRBejeBY
	 uv8M6KRjwwBMbmEQu4jSHY8wTXNTJF/67BYD348C6jOkA80LJfJkNNaL13TBOcyCB8x33
	 +1LCRQCpF7EFX5e3L0W5v2UQdhX0fSFYq3fBcfjwHHIRa6fqIb5dOwITXkJMcOPD6jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8B9wU8yl4kLkzwDe466ja2LliUga06U4aiM9yk2g3WE=;
	b=aTZpeDjqWv8xMCXFYfr9upBSpnSBJkWEqCuoUzWcI1GI7OsTVey/vA5EcJGJoAnimLYw
	 qFxkFsBMt90PPbI/zfBWquqo2wlGRMmEfEVcGxoGYT7HAiz7NOLatJbfB6Mgyw5esirVP
	 F+L40bSuLONfyaKKKA3Wzrx/X9tEyh+WbwGoSBLHidRSHGzWKYV2ffVQUzzfzAUZXyctg
	 dcfnnGEyNBDOoj4yEkp4jbRKSYc3dX7e78qN8AhVt13T+KTW3xsDC30qm/kIae6xjEfyF
	 xD7n6+f+9aYVcwgOCMLm7mdIfggPJpdY9QqeclRGOvqcoLTMoYW/T7sSp+5qrGDd4Jw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kcwrXZtV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798021158;
	bh=8B9wU8yl4kLkzwDe466ja2LliUga06U4aiM9yk2g3WE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=smF2T/nbAaYrttJRdCHu87+CRFVUYgwJ9g2/rieFISIyqTt0dG+u0tZNpiCPcOUX0
	 +XC+bFGwoh45HEjJN3zMkHBpvJYPY4Hb/U43G74pbimQpq1WsGpb6B7FYjlmoJjWZ6
	 hrhWzhXttkyw1RHtqtjYXsBKjJI91Bw3um3LALmg3jLULhdJCFGkYrpmWYgbU/KUJQ
	 18hZYKGmrHlBZbdttBGbOwv4qXSoK2o67D8m3AE+QjVZDLv4oGM3/M2cGwXptBoHIC
	 f3MNYSto46pUP68rUhx4bbyHYVIfvaS+tocWFI2yd2/M09QQCJ4avGsk9VmcgUBzhS
	 i/mU2MGqUJukw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58ADF40B1B;
	Wed, 23 Dec 2026 10:19:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D3C4D75
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA06C40A38
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f8DoL9mb-Bm3 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D844F40AE9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kcwrXZtV
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D844F40AE9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso14223025e9.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798021152; x=1798625952; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qITG0TZWWETc/F6wdaKWpeo2Ob+2JTxO50hQO9JV0Xc=;
 b=kcwrXZtVweiLSO5gUD1bkb4ZBwcUrakUBKsTkNhBkQlO/MLDklZtHXNYSEl1Dc8K/c
 fiXIItxkfkM6hN7RYbqHy61iWUu8T2UiydkUB2yvDRICumjqmvxUhH3611ShV/QBSb15
 GYJfLsRTnC8MTmF8Yr54SozSIJ07KHRzqVJueMv+QZDhSFh9aNizxAgyq7K6qyTv1k3C
 qbW2VNs9pqHtEXdTX931opO0G3qs84pe4p5W8B88Tl8VG9+eRodlSRLYYMuDkoQJjjV6
 yp/CXI8pHHPhmMr8K6vhBpC8rOKzu5BTP/IW9Xwf5MiUKxJwq0Pxbd+SsTqpJ8T3jr5I
 +8Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021152; x=1798625952;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qITG0TZWWETc/F6wdaKWpeo2Ob+2JTxO50hQO9JV0Xc=;
 b=WDjel9RBVa51DYOuW+0Y7H4Knfa47oCf67WzQKbrksaBK7v7l5El7DFdcn0RbapxGE
 3NWKptsCjwCmb2roD0wmEVyiyJFaNcaeopM6kpd+sY/gwusT14/ji0XnTn8QehKfsjbV
 PYMgYJvQzEzOBJaP85RMvAs9TggNKulV7FjOlHOck18IgkEUW5+r6x5S16vINUo69XJg
 3SYI6eZBVVDr5RkrCU8hC2owSp6LEagmOXZWbBbrpVwYA2lGXPS8DrtkdJA/38VMZgtI
 7tPAkoG7UtpNndlW+WvcQ0JrN/fV7Q5kvy0DDnNXR4POYRHxXWrem/elfTS+JNkBOYNx
 W5uA==
X-Gm-Message-State: AB4q+uHb5CYutxX1C/IFP4xRc7lo/IaTTeapx1XswrmoL4i9JgPB9u30
 2QJE8yqcQ8LNrVLjzOa044ZxVi+AZ3IiQYZB1xs0VF/hXekwNccJ4C1P8hWHSFPv
X-Gm-Gg: AZFdTZcOXlAjjgc2fABFuuydx9OZLZOYonskpLzdDDoCBNTV9SkNsxZQFs8oCkky6Fv
 D3cEh/SGdf1+vFlfHQteusfpBVmQVTI/SIgHM9eZUhROPkt8nEx3jER/ftyN6AqdVA7oIzVrpbK
 BbtzRnbflTckCGHIZcjTGJU3DKSallzy0gdUECcdITJ0JtJP9sX7fl2UwiMKLXH6OAcJAtA6muc
 g7vbJsk30MtwtslDXqqoqFRPYmOs6nQ2rd6MliSV+A0+r5jO4bIjXrmq8+Yzldfb19VIbFPSXkQ
 bh2hriA6CQXIEkHbUhTtXM6mhNmIijC6YGltCD3fCBMk7SOUs/uq1dfLjvzAwtRLJwquxyaJhj7
 e/8oIlP8K1XwgDGt0VKJYPIjqxxVDNsY8Qe/CUHfCmL8LIWrTSG84A/p3uh0RH5xTjO3nxeSEQW
 AelM4RuvUuq5fKqAGniIyTDTdoTGhZiOLKmcEB2r5iNgoU0cScsWiv+OYHD8mwP3QWd/1zJA4qe
 BzDJd9IfNsXYSFBtt+LQn6v4snLjZm0+04hFkeOr2PIKfLUhhpogMXXOQ2d2fYUXUJNA7KkhTh8
 wzkLbb9y/MyjTbASW8APvLlgpdbno9GuYm5YqQZfOT3YPLGBer6dwbPyoyKZaq4Sw7yP/AR1ZML
 8pnXIxRr12qjYSU+kOf7SPSLFh1qx85e5+lnX9icTSjMomd5PNHzawmoPtGig0Rd265tWqCXvDJ
 WGBZ6WLXXxMvmMLSLC8PVy0NuRmNAmQZUdoFSyfKVI+lPxER5Jwgkm+TuxeXCEGuQgX7XkH42HR
 4Q=
X-Received: by 2002:a05:600c:c049:b0:4bd:d38b:41dd with SMTP id
 5b1f17b1804b1-4bdd38b454fmr65569745e9.21.1798021151581; 
 Wed, 23 Dec 2026 02:19:11 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm359871375e9.12.2026.12.23.02.19.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 02:19:11 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 11:19:08 +0100
Message-ID: <20261223101351.7934-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
References: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/3] package/musl: enable on PowerPC SPE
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit e7d77fc36e18 ("toolchain/musl: disable for PowerPC SPE") disabled
musl for SPE, because it was not supported and did not build. musl
supports SPE since version 1.2.3.

Tested in QEMU with qemu_ppc_mpc8544ds_defconfig and musl. The image
boots, the network works and C and C++ test programs give the right
results. The test programs also work with a toolchain for the 8540.

Also tested on a Turris 1.1 with a P2020. The musl image boots there,
and the test programs and the network work.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 package/musl/Config.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/package/musl/Config.in b/package/musl/Config.in
index 70475326f5..5c64b58a71 100644
--- a/package/musl/Config.in
+++ b/package/musl/Config.in
@@ -20,7 +20,6 @@ config BR2_PACKAGE_MUSL_ARCH_SUPPORTS
 	default y if BR2_s390x
 	default y if BR2_sh
 	default y if BR2_x86_64
-	depends on !BR2_POWERPC_CPU_HAS_SPE # not supported, build breaks
 	depends on !(BR2_powerpc64 || BR2_powerpc64le) || BR2_POWERPC_CPU_HAS_ALTIVEC
 	# sh2 nommu is supported by musl, but we don't have support
 	# for it in Buildroot.
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
