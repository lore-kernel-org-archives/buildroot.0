Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56C8606A325
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 00:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TTRfFwXM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbrH84Yn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C378608D9;
	Fri, 11 Dec 2026 00:03:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MvWWKDfpyaPu; Fri, 11 Dec 2026 00:03:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8A4B8608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796947416;
	b=kK8tPqHYT3/4mUopBz+q/GFCKUNPVbnkqG14LdUG4q7j5lRf5+8n/XujEvmAASo1TL3M
	 Lit8xGQj0nX2kG3KATem0RHGN/uaMYVXZ19+NH5euO0WqQJnVLP5OhDfOMnFVs6Jz0b5A
	 7sJduz3u5ZKiesojQV5Q7hOy8w1RhhZJC6i0MXHUMOGBegnTTXdXkP4tm/WfsxXsKhwju
	 N/y3e0wgMWFLdQvOlbdf5UIN13Nvr/fGcnfupy1825Vql2kh3xvpGaGUuEUkjYd0DLXPE
	 YiIehAWPAM0zsxMQ0KkYQxyzQXy5ZKLYWERmOQwBS+Amd6g2moopH+xxBHZcbVEzYug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796947416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QF7fN7WHTuogy87gC9kMvKnmBJTdBwgxiD7af1nId7s=;
	b=hlqol7FvLi5JGB5yxhQTSEuXlbEAzswNGtHFVdW5zoZR0MIjTO/0BwK/eXRZEAd4kRmO
	 WLPw0qwzNTzo/kBDD1ilvVNX/Mv1IFaPT9rHs4l48pdCzTI2TJkGEGBMZQuPx+f1y60iY
	 Ckwlx4LciOdb8JcQtZyb9QFD7sNm6QXbWTeKpKUqe4VRdMTBj1sXYw8FGSYMzU+394lmu
	 Lz8wJxSyumVKRhpySzbX1Q6DjzQvUUpVQPqZl2cTv9aARDqdzwD2+cOgrgqoktwza40kx
	 tHwDmXDRr6iH4Lrc7ZvcmLR5MAOzS8pn5iSRIm42LgZPIAU01L2iFnV5OAse8mBkGtg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796947416;
	bh=QF7fN7WHTuogy87gC9kMvKnmBJTdBwgxiD7af1nId7s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=TTRfFwXMvWQoR4SvZmsbM3ZP/BtSti7ZgRxeAPObcG5nq7XzEZxrozcDWMtYDZ/mZ
	 rRCYgyjRrwxmotsQSGKrtHq1kpjGudoeCSvr95C9BiL89Y9Q/sRPIzmNwSgJQSl7JY
	 5nMOuAeOEsEKCW5AWlUXrAxbRC8tvcTBi1awp7afyrHLfq8Yj+iC+RI2YVfEPNAMgE
	 Ic/3EJKJ6ZPLB9OakRbHYrE3oa80n1MTUUPijBEh5zrhGqJ9IP3JDe2+bnVgMoMKps
	 8TDwnYO40qW3mzUOg1DQLsQvhlV3yooS+flHPZvNSVoXQ5E7eQpiHEO7JDiiyscjed
	 ebpm4J+sw0xZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A4B8608A8;
	Fri, 11 Dec 2026 00:03:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E14D0D3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B980A81135
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YFl4STqIQQZv for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 00:03:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6BB2080E48
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dbrH84Yn
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6BB2080E48
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:32 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-71ac798b8bbso244092eaf.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796947411; x=1797552211; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mg8i7fiHmI+gQXtG0QvIiEQ0fFX3I5ZoTtKScyVqHHM=;
 b=dbrH84YnJNOyrRHj7IQYF3dbLFHFh3gS8/XVnG58jmc/muq/Gxlmvh4xCqpX6hNzqs
 Op1gDaiKyK2ykME8temN58IKL4kBvziokF1lCKESNgoeoz+aISuR1Ye4QP7qpZy/472x
 fhUT3oTFbGjaMecU80YPmZJpmxxTB/N+Cu26TqK5dd4cJX+wzHeyKbOdniwevqlMACXq
 gbArV6SOlT/dFvXL6ZJi31LwGyCTGqHvXE9OqFUAIzL67koLR5UDlkRgRZBhQj59eafa
 X+UnPB68//pCnbJdA+5OwcP/HiKRx9FpOaVQZwJ+9dGRtLJiAAHqX44M1AjCtMiP060H
 PolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947411; x=1797552211;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mg8i7fiHmI+gQXtG0QvIiEQ0fFX3I5ZoTtKScyVqHHM=;
 b=pomMlUnQK0NPpGAmD4XJbazzQWN8oiZjkzO6qu2+tAae2BJxcfxhiBf64xJAfiv3kh
 PJjOHrNbCK1hmI0TskB66UMAH3JyiEKR4nXRbp/GJwIw53bbY040pebkG61/Putr7yQE
 SrGatFRLDbw33db1ratwZy0frhqoFaiDT3RN18Go+poJNHyfjhzv2zgRKG/qKmG6vEYJ
 RtUMkKdObDDwuLbO/ZToysvXOey5oCbqv27jvEX1fzvpnUwNVF1JYMfpWCQwGDOn1fe3
 0G+cz7IDmq4CnxzrhjgfjdTbfQ7AvtSqZGQUdmMiRaqmwmef1BJwtnXduGFgXzDaJMoh
 ZI+w==
X-Gm-Message-State: APuU4Z8yK/MKPxQLwIHwchi9wZdvTjeulcbMoGXXIwWe7x9j/LEnAC8Z
 e5B8zs6NaMhHXwruvpO6HpTIDlabU50fb8fAew5qsj2V5UJN5SJ2FiFgBlJeJmqGNbw=
X-Gm-Gg: AZFdTZeD5Z+4lh6FFeBkOT/hsuKV1YTCOnnP/D8WsTPhSJm5G4QYezDx9h6e0+PelwB
 D4TqNZOPYEPA1BOyQxjMOhOOsu/nGQ9SkGRG+ERAkHk3gl3TWzPCvPIpBLFLYiMawY5XO3lhq7V
 JO1TCngLiPmSxKm0zQOTJGCUi9WiZk6vFcvyM5CKGOlvyPs/BORdjSrRDmkj6cRUobK9C6qW09/
 2WLydWuaPxHC07hd74bEwF2tIChOcjK//ZBV2IT5Z+UGeyds7z4J5wBy6CouimkqKW8gfaxjm+8
 XZVfapgbAckxLdyoK4oMc+RC8uznvU0pHvYRotiEixw8x9u7XG/oEd5X9Gver+RnaCHVKfeaWFo
 QP/WfJ7n6XZmFV0TEQA/JmduMfOgE7czresLxM/ELAZbHJrwLnhBuZVEJqog7OOX+vGgMeMGlBl
 ZESajyxNcD3YygZIL7reGxNwWsgdb0GWxzSnLYmqLMqTQV1yTuEkynLwmmrJYaS2/NZRDd13y8x
 yiXc5tNoQycL+39NkKD6hv7VjjWSO+aUmezcW0zQc+9d8YKtdhQ1HodTbUXGuBE8XNfGbdeSQxh
 D3sthLTkC1RjrfiK0PxXpWL4VzdZ1cuqQYf+k43VDKGHh1Pl1N1lcoRmE2Yu3WR0mo6vfVpliCG
 8Es/kC1PYROCE4xmlGGwdzN8Oz1OtwaR53e6JrVutmjLixtC5dRrAXPBDKbr5qxO6MfQHRMhyAp
 0+TZa1JHz1I6ZKsmaT+UL5UquoCvx2zUOXL8s8uOz3sRMnZR+TA9aHemUhvVZ/DBucuw4z5Oac1
 I88MUiZCncNZ+3cDMHdEsqE
X-Received: by 2002:a05:6820:198e:b0:71a:fa49:2f33 with SMTP id
 006d021491bc7-71c4cf483c9mr650109eaf.41.1796947411138; 
 Thu, 10 Dec 2026 16:03:31 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4d5b5d60sm449127eaf.6.2026.12.10.16.03.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 16:03:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 17:03:09 -0700
Message-ID: <20261211000326.3590103-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-inflection: bump to version 0.6.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-inflection/python-inflection.hash | 4 ++--
 package/python-inflection/python-inflection.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-inflection/python-inflection.hash b/package/python-inflection/python-inflection.hash
index b170d3f6b0..4fa5f6471f 100644
--- a/package/python-inflection/python-inflection.hash
+++ b/package/python-inflection/python-inflection.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/inflection/json
-md5  c3287d4f0e3bdf625a52d655cc514403  inflection-0.5.1.tar.gz
-sha256  1a29730d366e996aaacffb2f1f1cb9593dc38e2ddd30c91250c6dde09ea9b417  inflection-0.5.1.tar.gz
+md5  084db4873f4f1d520f264062b4c5e5d9  inflection-0.6.1.tar.gz
+sha256  8ae5f93bb0fc7c52afad1988f3730b3d8c56cde9dbc16effcd9b874310e3fdd3  inflection-0.6.1.tar.gz
 # Locally computed sha256 checksums
 sha256  9e9f9b4b2e7543ad1486f1328bf9ec50e5a5e2bb9caceb59652496dd61e64133  LICENSE
diff --git a/package/python-inflection/python-inflection.mk b/package/python-inflection/python-inflection.mk
index 7c030e99b9..f3044c3bf7 100644
--- a/package/python-inflection/python-inflection.mk
+++ b/package/python-inflection/python-inflection.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_INFLECTION_VERSION = 0.5.1
+PYTHON_INFLECTION_VERSION = 0.6.1
 PYTHON_INFLECTION_SOURCE = inflection-$(PYTHON_INFLECTION_VERSION).tar.gz
-PYTHON_INFLECTION_SITE = https://files.pythonhosted.org/packages/e1/7e/691d061b7329bc8d54edbf0ec22fbfb2afe61facb681f9aaa9bff7a27d04
+PYTHON_INFLECTION_SITE = https://files.pythonhosted.org/packages/96/7c/85712730c674063d104d4577b75e748a72ba1aa5239ff730d30c26aca8f0
 PYTHON_INFLECTION_SETUP_TYPE = setuptools
 PYTHON_INFLECTION_LICENSE = MIT
 PYTHON_INFLECTION_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
