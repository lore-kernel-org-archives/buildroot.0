Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902F8606A32F
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 13:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZGwYycoi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ntj0BAUr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 653704053D;
	Wed,  9 Dec 2026 13:50:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gv5MXjX4u6t7; Wed,  9 Dec 2026 13:50:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D3AD404F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796824237;
	b=Y+YQ4MAX0tAguhzrNY/tRuFePoIXyhH5cypzz6Mdu2pVLPgZ6l82WiacE3wP+377n+ms
	 oxeRQ4qFRJ0gBLTkAgaCNNU/Mq1bvZ3UvJTc3LcAEzZuLg6JoFzYgMawIKQK/ilFvCznQ
	 5n4K2hJx7QFEKKxylfxx/uzF3uVKKNJ98D0FD5x0O/yIREzpP6tiSNkLZWUeHccK/ty8J
	 UoYVytswx3bvLUtySIk7iEabeg4wKRmVxpBOtK2d9/8hHV6+zabxj1Kh8LRgAqNUhRWob
	 gsAlADcw8CuQCMTUXCch8mjGd6WoFFTvnsAlvYEh1FUl/YRhuW0c8BsyqB/SR4E80pA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+Scnt0z4sy5Tkvkk+rjQQeDt1EmFkB5R7ZGs5IDO62A=;
	b=DpTeKahhH8/4ezi7ZB9/f+1ub0AwqUlz+67a+A5S8HHy5BAAR0gRgHtXDokH0+5q2zxC
	 7wt37akc0qY/xmf556lGx8mt3qDdOop7YXZcKB9mJmQsxk7HcXmlvXD8vEIrmg0mDZZfr
	 zyTSbiyleExSf9iinZjP6ACfLCqv7TAwNbFU0kLn5+8+jflYZVUj9YPLKySGUToS8F4D/
	 H+EKTYIWsiBNJnvOPjciodd8LfS6cl9Y3OvwXuE/VncegU5kxLJfKx1mODzWwxJbZIFNE
	 H/J0POQoqkKCPHqB0oUA2iB0PeRoGN05wj62x2CjPiUlRImCZuSh8AXhdbZLESaVbIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796824237;
	bh=+Scnt0z4sy5Tkvkk+rjQQeDt1EmFkB5R7ZGs5IDO62A=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZGwYycoi8y0BhiYQYxdnS3/KTsf+ytvt0MjrrzPTdW6eH8GqsAEwoAp7BtJatpQ7B
	 ZpM+zy+ksSnz0V4lkxkzXb0Fi+z9H61Q7qC76EEN/EWoCfVHsAReAdXuyHMugG0lCI
	 16MMhnWi55WRzE/+O3DE5Gl0yNkeHDfr1o4PdkG924LG3X108u3b/2NVad2scjtYCr
	 wlkfCU9g1bm3gTXZl5kyvsAxWCP3d9M3K7bQ8hGB5zyI0M9QbDftvwchTiSrl39y5p
	 rRvTSEhg0ozd0xV6qFKbTlvqvJSyuxeWEVVRfSIb0MSWhMfJqf+TWQ9CbewtHdXXVe
	 cK5R1oKoL+2iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D3AD404F4;
	Wed,  9 Dec 2026 13:50:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07EA41C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:50:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E1B8240103
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OHUDCq-oY_Xr for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 13:50:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 863F540076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=flaviu.nistor@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Ntj0BAUr
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 863F540076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:50:32 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so665497f8f.0
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 05:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796824231; x=1797429031; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=npAOKS3UpeDM9RO1nmzzJ6NbJTsu8hv35CHLL24Ivj4=;
 b=Ntj0BAUrkYWmrCAec/Tgn1njsIn7nV1saXf2cRNtXZQkDFqZMguzpcEIccKaJU8inf
 koJhAnE653kvXd2TJ+aYPRCxqUhggqf/Yzx6maDFLSFIsit9YGi4/gLiNCWwYIQJuA4h
 3s5fkUd+sP/MQnCize37nyeI+pEgBGo23HfN3DFM2uZlIrjwkPl49UIJW/qw9N10/rNa
 85lgHEzp+Goe0dJGwjdrlrZbAZ4SCLBmwNrQbzjbzvgD4c/cgKiokqtbPB2X7MTGTjro
 E+Ak68/GaZQlJ2ByOUPdWM0u2rLcwtdAxoJ5wZtOoGp5dg3/jAYtPDKnp0nATKYVeUBO
 M41Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796824231; x=1797429031;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=npAOKS3UpeDM9RO1nmzzJ6NbJTsu8hv35CHLL24Ivj4=;
 b=PaCF7Zyx5/l4p2Smz2Oodb2sqDuY9y675EWl5rxpD86S+roKwg9kjMyIHP0XD44Xyr
 onbUSe1B0tDnb1bi6AhcnfOuaITN5TObwTTrvb2ILm2/apUKYWuc8MSRRrmXlktL/9v2
 YE4LDhvcoYrz1pdorexHQ2YFNRM/VdljflUc6m+62W42Zo5/KIvIoRkePFyjooLzxXNI
 wberGEbSt2tQerioBe2G15M6ycaHJoBTfsUSdn6gV9YhjLDFTcZ9RjIdYJRJVFa08X+j
 yy6oxLL13lWTo8jM91mZgigGGqnvsPGQeRr8ZFVRlw637GGIyeqac1Yn5+32YYAEcwCW
 CiNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE4cK0zEtNz/zVhH3ETdHqhbKwiAzusYL+7qhtKEiXUgf1+L+gqy8M5lR823abwg9yfju8fNXgyH7M=@buildroot.org
X-Gm-Message-State: AB4q+uEDwtwcKD9Px9KLDXjZb/f91ccLGg01DYYvOkeuPiFMd8Qpb3vA
 n90k75b9SQVirBS5uoR6KFAsr6IT9wZVp1XC4O3DKkyfYyhaQF+xfw8D
X-Gm-Gg: AZFdTZesaL0HzlzJW0W5Lawv3/RviPjFoAp6aMcCNPpW+/8WrL7kDAwsFOQyBSRgXiZ
 zJBG2hyNL10grip+ghrvEVf2/eB3l83eoVj1TDJtYIVBPn9NFEwG7OcDngeAiHBs5N66QC1aXUV
 coFIh356LTrJzMAVTHMaiTGFLkP3puVtq/dMkEw7Z348FyZUSPFQImnTxxzbgwKKNGArqOV519K
 /h8TgJLT26UL6Ja+vAsFteACwU8+p+C0MptOg9x6pUMho3g7hjuimx/KoiWOG/9vrmoiNraNEhF
 1RlOoH6Mbi4axUeHZDHnhmU30SgVrBQXECcMBk4OegNiD3BrYWVDrmZoztzQ6f30WaqWmY1/V7v
 pMOBcwrRbkiuJH85k81fDs6pE0NIGyhvw05yZ9YCUxph1i7bMYIvCSyMf3QUBKt/JstLfHOtift
 zM49qK3tjDU0KmLuz9AHHM0aIQwdEHAhmchlWr7pz6BaAa86x1hrNctjXtZKCjFFUvrsVJAQ5ml
 ESLv2RVmr4lYssBnQHsTPdMCgVI/jEAsG2Pqs08XsYWHMx29JAXI3ps7qZuF2CkXoSNXO/qlcY5
 bgjj9Cf5LHxFKzKQuEWLENObn96ONgs9WfRqf/EGBq/ZJZbHo5pP9fdqKYoPcEbNmfMQVfJFvKs
 =
X-Received: by 2002:a05:6000:4517:b0:488:88ec:59c3 with SMTP id
 ffacd0b85a97d-4e045b74dcamr3832354f8f.14.1796824230968; 
 Wed, 09 Dec 2026 05:50:30 -0800 (PST)
Received: from flaviu-Aspire-E5-572G.. ([5.15.76.5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0286718easm6633415f8f.29.2026.12.09.05.50.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 05:50:30 -0800 (PST)
From: Flaviu Nistor <flaviu.nistor@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>,
 Yegor Yefremov <yegorslists@googlemail.com>
Cc: Flaviu Nistor <flaviu.nistor@gmail.com>,
	buildroot@buildroot.org
Date: Wed,  9 Dec 2026 15:50:27 +0200
Message-ID: <20261209135027.40315-1-flaviu.nistor@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cramjam: bump to version 2.15.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Flaviu Nistor <flaviu.nistor@gmail.com>
---
 package/python-cramjam/python-cramjam.hash | 2 +-
 package/python-cramjam/python-cramjam.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-cramjam/python-cramjam.hash b/package/python-cramjam/python-cramjam.hash
index 694d373262..d5925704ba 100644
--- a/package/python-cramjam/python-cramjam.hash
+++ b/package/python-cramjam/python-cramjam.hash
@@ -1,3 +1,3 @@
 # Locally computed sha256 checksums
-sha256  5918f1d51a7d114d56c9f49afd2f303a77c4bab13f90b6c949da2736c0082f84  python-cramjam-2.14.0-cargo6.tar.gz
+sha256  2c4d4f548b7ed2305ae1ef973fac40874d19d085d9e185df4efe4e61d63edd53  python-cramjam-2.15.0-cargo6.tar.gz
 sha256  b4f882bfc80d27a3732789bd883a8c1d342e8ffea7f622a71b3dfded834205ff  LICENSE
diff --git a/package/python-cramjam/python-cramjam.mk b/package/python-cramjam/python-cramjam.mk
index f908a48728..81b85e4ccd 100644
--- a/package/python-cramjam/python-cramjam.mk
+++ b/package/python-cramjam/python-cramjam.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PYTHON_CRAMJAM_VERSION = 2.14.0
+PYTHON_CRAMJAM_VERSION = 2.15.0
 PYTHON_CRAMJAM_SITE = $(call github,milesgranger,cramjam,v$(PYTHON_CRAMJAM_VERSION))
 PYTHON_CRAMJAM_SETUP_TYPE = maturin
 PYTHON_CRAMJAM_LICENSE = MIT
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
