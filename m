Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89857606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dEb0TgBH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVE1SiL6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6527081135;
	Thu, 10 Dec 2026 22:39:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ufsyj7PZ7icw; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FE5F82045
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942378;
	b=STajB1+NvS58cA3Z1tGluzWChmByeLSedBeBRItK1G2s3t5nBiGjSM0LnQbUFE/R6FVN
	 +rZpKNM8kKVUJ9+0QUusvxguQI51JsiCPKFrralIJvP1nlqbZbYNBrsuvC5z/FQwglg8x
	 ADWVDvyAPXEyG2PsptlKX3zFTET/pQM145eY+1b4QJm3IuxZk/ElK0vu4tnRpHYNNgPtP
	 3JfAtM9icsQ3taX72UmPylsGK7nQfjVplo86RyB1UUaJs+5zr+tE8O59HuJMjgntAuKyQ
	 aXfq3qgHia2IBo19CBvRmBiNUAYtgVGDibMd1O/mgEfkN9l9tAGM5suBwxashuHXLDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/B/Y2G12YBchcU34JxhJSVkVE7bWu7L4GpihG7daA+o=;
	b=GVd7f9/2/f5FZuppKzgCAUIbGBAVg4t7+6XpxZ4OVgXSjnV04SeAN4hL88gOJn1opoT0
	 KrxiJuq9BdgNmJ1vN3g5ZveodSUJX81w/dm9gPS70U4tTs04M58PApiYsU/LXgFEtlhpl
	 OJ0Spt/UAKjM9H8r7O6WjjtxM4aPwgfl29Mjug8MIW+WFXEGGUeD0c4tL/R+6s0JhEkLf
	 brcM+S3S1UW21mSJp5mjavY76qiPiem8YScuq9okix0KGrJBIlOAecrcfE7aJ/TWRqZyy
	 sk/8OUdnoPSa89D2IYtuGMQoahXOS0/CMZDciSsTyajm6D5fKS5TLF/ajNsn/eWSwcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942378;
	bh=/B/Y2G12YBchcU34JxhJSVkVE7bWu7L4GpihG7daA+o=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=dEb0TgBHNScYE4uWCdnAZZsLWqtHra2rWYZ7TKNMJGs1yVzRXpUpk02ectlZdy2tw
	 nBOotQIoA50nIIhm0fgCcrfSbJpoStGBHaijP3QlzlxRrwVZOTbbE1LttSCM9HYKGd
	 HKj2AKzonNko8OClUP262HH/5H9+7vS+Ozqgrc2WvZU/Iuro7KYsNCuTvPyibqXqXf
	 M+cj1CndTCZFIOtL6QL1lPJXVVKK0WsaXDOVhZllUQcNvlIWwacv+rvxYAoWMjm+jX
	 bA8AAMK/iahr6xpLhtPMdMArJnO4gbPPV80tSVwyKrPoA3e1kzEX5UAVI0i+bZYGFq
	 5LhK0GRXNVYHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7FE5F82045;
	Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 41259364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 32F1F60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dB57pBdoTTuh for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8678D607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vVE1SiL6
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8678D607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:29 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-864496f9cffso37593a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942368; x=1797547168; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JhtxwzEsdLggAsx1Uo/rm6NB4aQva7KEmqmRoHzjqSw=;
 b=vVE1SiL6J6QWMgZRA2/GFpR7HLMjFlDPfpMXRSl3nCoRaTDborIJvVXzYMT8xuKpCB
 wR3w2ZZsy5Jhfe3TdD4pkCtSQHeEWfEtxgeJ3Gokw9TQBqyKWeeyq8ZQ4cB/HWm2OWRy
 y134i5Vv0GwgP10NGIf+IkAbBzKsbwfBtDa4s+6+Itt8J8sTouAK3vprhjJTXqzQs4MA
 fyufST73eiwFdHq5+SYxpPXzBdD/UZXrRF/41z7BVnaflIBKvFcEMlOm4/Cj/zdl4tw1
 sC8kWFbf06Y2Sk+Vq645/gignr8JPXSn3OdHBJCjOVwUNTHAni4olvIG3ca/j95zN/nJ
 7X1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942368; x=1797547168;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JhtxwzEsdLggAsx1Uo/rm6NB4aQva7KEmqmRoHzjqSw=;
 b=DKDPWzLTTPprujw+X5zBb8oCoz8OosjMKw7FHjtfs8DtzzAV+jsy3weFwDXvSOf/83
 QKXj+zE/oX4MSbYWrOJHsshdt2k4StdYBuPj8QxgyQNB/Ex1lI0hnEiB6482lxEqXKkB
 OB/4qpyHagGJfiRy3UvqS0b4kcfcVx4G+XKgkEE+WvRwGYpoaLm2UZRMxgxnEoGRZNjr
 G6sYvOhud3LFrdNWg31jWlEasgPXXNSy345JG0YTih2MxnHl6OP6ZFl+177odNldPVMK
 hsMyNfSCedPZAMj02JMd+0NymG4qCwXyoSe27uuWbYWKgwpmFQVw99D35vHp1zzKn1nS
 PKuA==
X-Gm-Message-State: APuU4Z9iqumhX2j5s3TyRU0NWAyWBwlAU88R6EYKR6odrfUHfWXtSeHN
 9fNIeTMtMJIXV+7ApvdeQZuKF94PjtVxL5N6zc8/yigQmk+SmasUbIyCfsXDSj5xikQ=
X-Gm-Gg: AZFdTZfuCpBBl2IxcQI1RCRQUb1HQQwsaC933kQyHsz8NOvdelPjPX3YxNjx+Gz8ukg
 6UYeSYc1FZ6T+paYXWBmKhl+DTtdtusGwZ64UokNRb3sRdnIH5s8ln9/LdCT1e3TBVP7+pNthG4
 U+PGP/ad/nWnyWozGtu2sjh9BP+pu19qSvXScl0ECxot7VgSOt+JyQfMeeazjoNfzXJqiR9h9U1
 54ETnf8S9wfJeUTwvRLTvj13kKYFj20ixXCORo4TuzdX4t0oytaSLIbBzQZ4/a+sK7efkaQUFmQ
 m9htHQC2+Ytr16aujDC6b1C3eib9c6SOd1QwOwf2gwBIMK/JWxw6iJ6j2E0Gpc4JoppOTdGAEQ7
 0z9UWcOgnGyuuZuNtBiqiWfDS77LW8h5I5M5hZdyOvKfhAxo6vvms1i1BSaXzk9uXFSp8hxohHB
 oai8qSqC657DKou/YxKlllB7qbm5JyZL3RBkAs8sgjRB7EuHEvfZXyx5C3V/SGHmfiVAfsbExyK
 9peIw8K3luZ5lMzKjx1vK4btCU9l9AQTVJR9hf3XvifAq5oaQp/aevRJ3IMphDuMkSWISiaVM+f
 tE/0neE1QwiWt8a+m/e8FbEg0WBVaOWUdkSMaKRbgXBdUwHjjDgmm/Bck/C4HQ9lApzb35YKCXw
 AqlA6LMefUun/Ib64nkZ8PImyFWfbCAmebXKpiYt4aU7d5oEaXv6Zh5+lo6/e7vMCGYJmsrHOmD
 1Cg6Nnty/HavXX7tFBD6mPQBMX5UZ9qa2j8zh1hb1npRaivi3Akn1TClGj7QUk3uWALBbh4IDng
 GX3cN7qzk1kN1DrQn7cLJz2/k8ljRXJZ3p2fi0Oqvv1TQ==
X-Received: by 2002:a05:6830:90b:b0:864:44c2:e30a with SMTP id
 46e09a7af769-8645cd9f618mr395815a34.3.1796942368383; 
 Thu, 10 Dec 2026 14:39:28 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:45 -0700
Message-ID: <20261210223840.3536640-31-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-servestatic: bump to version
 4.5.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Sebastian Michel <sebastian.michel@oss.othermo.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-servestatic/python-servestatic.hash | 2 +-
 package/python-servestatic/python-servestatic.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-servestatic/python-servestatic.hash b/package/python-servestatic/python-servestatic.hash
index 53aac230ca..84c7d10350 100644
--- a/package/python-servestatic/python-servestatic.hash
+++ b/package/python-servestatic/python-servestatic.hash
@@ -1,3 +1,3 @@
 # Locally computed sha256 checksums
-sha256  26daee2d3a8dc538116a07129612848e3612c2720498a48325d42cec0ae4e4b2  python-servestatic-4.5.0.tar.gz
+sha256  4434e1dc1e7bb3fa14f8e4a73662f102bbe9239fb27e3f4a76b22fa4f9c471a5  python-servestatic-4.5.1.tar.gz
 sha256  1770e2fc440cce75b2b2bd1580c6d59f58a497f0bb7abe91a0136bee0f688bf3  LICENSE.md
diff --git a/package/python-servestatic/python-servestatic.mk b/package/python-servestatic/python-servestatic.mk
index 90979faec9..61398c3668 100644
--- a/package/python-servestatic/python-servestatic.mk
+++ b/package/python-servestatic/python-servestatic.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PYTHON_SERVESTATIC_VERSION = 4.5.0
+PYTHON_SERVESTATIC_VERSION = 4.5.1
 PYTHON_SERVESTATIC_SITE = $(call github,Archmonger,ServeStatic,$(PYTHON_SERVESTATIC_VERSION))
 PYTHON_SERVESTATIC_SETUP_TYPE = hatch
 PYTHON_SERVESTATIC_LICENSE = MIT
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
