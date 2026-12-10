Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DB6606A33F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nS6LEKjk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPkLMgS7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84D6340D9C;
	Thu, 10 Dec 2026 22:40:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E-TCo5po6aU1; Thu, 10 Dec 2026 22:40:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D1A840E09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942401;
	b=tQv3OdIbQhl9nSwTyGOt7/A5Vv5DF6HIgonjpcwQIuzJb06sFJX0ExjogG9IeAxCM2nt
	 tRsIwArwZdg7hqelfHF73T+X+Ot0DFxlGWLNFH185fw5Gij2zm61w+NJNQlhat3vkZXvN
	 vd0MD9TrtEL7Qw1ltu7CMjy3Sr5rRYxvWexDHUNyvZG63Luk1mRbyYsL6yfbT00D3CmFw
	 FkLXHZHohLhuiRU2NtShUrGvr+qCaLK0ia04rfadRIpg50UYiW8+gYfBoo+MddijDOStP
	 scP6Rlqp7cvJrIPCBmDvkbvEYoDjiBs/bbRJYvki0HLBPvbKe6m/246wEb4RgnGJG6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9RcLtCCrqZ1q3JRfWtQDQjQGLIEwOTKxeBNsx4o70JQ=;
	b=s2UIjQOATcQfJql3HCYetpv9eDBvvct8AX3uoSf/rNB7sOzFMrz7xYVYI8XY1PnaXH+v
	 emB7oOw7gDEpmCpKLtmK0fttWspE+vn9+UDtvKK6iN7VKeMWOJguPV1mQZhJM6M43Ph4J
	 1JV2AOjYUVFG0dbY0kOgZZw2dYW15j7CNSm91kFcS2vQDyqx2rNyNhBFsZxpx1Hn4ypbc
	 IQcnihSEYm2hdLyp2E1Znworzr+60OjUmiS66DtGAwhT3XKca7GJtG0AUZLhWxmZ2cn4B
	 9EuiecMesN+okr9rgvJEkx9QO7iuMrKOfgCO39BOi7T84itycMm0zAfKQybmVpfv2+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942401;
	bh=9RcLtCCrqZ1q3JRfWtQDQjQGLIEwOTKxeBNsx4o70JQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=nS6LEKjk0tvCnfNY3YQ6jJcWhQVKt4ePr/t7PKqP5qveDVQPFPazKhCKAr1j0BMYF
	 1a8r8yKrWM/K/Gg9xPNW8FiTKqr3oDnAX7sdXhbhNx8vufSTwqsgNnrqCCBlr5/Bdn
	 Mav1jzf6yCL/eR+fYkg0r9uGG63bUxVSAu5kZ1F3dINyyu9iNXAQK9lMbNcJoeBV2a
	 vpsQls3jg/rgeVAl993M7eQaIxxrhbXNibRkJIUOtJCbUSVDY0/66gCjORe47QnGB+
	 9zPEhF3Vm4E3AfUGR/rcGqsvVi0YOS/QaKxjt+/XLy2hJDSb3oY78+hBP6y8FBwr9N
	 Jef1NbdzdYzlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D1A840E09;
	Thu, 10 Dec 2026 22:40:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 755BA364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5B31760B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wTmKd547j32H for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6F1EC607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vPkLMgS7
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6F1EC607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:48 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-8479f46ecd8so209453a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942387; x=1797547187; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aWi6sx6h3jdzHc9+3UNkbzw+VWrpmZDfaHk0XnQQswk=;
 b=vPkLMgS7+Pa6FjKR3IQgN9N4FJX4zoZc7s/ysNMZCOz4peVpXDfY4FdU9IypFdf1Vm
 xuUEv5o4kjnoK+EY/hu0UZ72/N470NZanm1eayyn6uk+H2Fe32cCFRP+GvZdZhSCNFLs
 AWYeV0Sq74XLxKkab8R2hWEyMbQFdCZPMwSDyyw8JMSi+WMIKY2vP2X46tet/6SpEBw4
 t1sm+raeShUMZXXeFkGK7lIFFMlD4l1HGQUY2QTqGKVRbSIoLZdX56RzE1XTu99EApI5
 gKIPTKArZLiOnCVuBVxV/k29XOFZLc136BZdPrV34Uz/fj5NKTh/yPiDj6FBIco5TFI2
 42HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942387; x=1797547187;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aWi6sx6h3jdzHc9+3UNkbzw+VWrpmZDfaHk0XnQQswk=;
 b=ObEW36tq2yCfM1dy1eg68rbgSGL8k9lZMnA0wh1dOBWzuF5Tj2sInJi3g+HY4yTr/e
 jPX8dXNWit4BbWtBYcb9QDTO022IZ00N/20u9Gtkd0/hfzqyRj8fvfM5kIegkAMP8g9I
 Rw3OS3nhDOd1BYwq0mNjLYKEcrx0Kze71KpgNcRJKGvCCfPqHrkVs8d/put1PQeOgPnJ
 pwKahL/H9bX2sXan57pvecSQhW9Fel2Gflb2FV5ZoLwxJcVqGC17BNh1kRb8ec0GfEto
 gV8yspCDCYFXDDfA0eXnWeRCzsZXZNjvB0RW30MmPSl6YvLkfhw7s1vL9MfHkqXH1Cl5
 MotA==
X-Gm-Message-State: APuU4Z+rOaIC1pWiVtx7ShrFwGWiT1tqriN6ku4NlxFa9ZQRCkHUdKme
 +4towYAehrIxdzQs/fIFiCmgRyxKC4aEZt9eaHA2XU5FDJUlowWQQIF+9bDi7AsWK7c=
X-Gm-Gg: AZFdTZcy4M1+IJO6ynZm4ZduPZ7+CIoihOKM9kaRrm6f+xPqUD8BRkurVIye/l2DuVn
 PJ/nPQDrJp3Dpcx7jtUXJmjbvfHTc5bdNuMI0mYoMwSec08Sp3rHPLeWZ92U3fJZC/73YOh0KrX
 Zq2HyePCG7vFbim4LIIq7C+TYNsrW2b0vCL3ntmwFGhmw6pjXNUr/n4A/lQsfmofEek9z/KzjYb
 yNvkSl6AF5bGsX38ozvu31dq/HGXaU7BT36BXocXY9CRGxbKORdNaNEIYWq2Eqle+BYqsh/ZSLX
 rDL6KSpRSYQsA80VQL0ISpAinOZu6+T5g6nLE5tq3ZuDXWcd2YHzOG/6Lr4ZyaKUtA+cjKQa648
 k2Ao3Jy8jFMcHtcWGsL/FwBhEwv93nqR9ubYLQTlduDjqKkyqZIRpdhWhUyGX5KyME/UkkoH8u2
 nhJt7pBwwpOeTbWmZdODBTAI8pR+jsdVJp1rdX824waiB6cS6PZvmpH8orLoeADopZoQpJAZKMz
 6MCv5ib7prw/PVV7qEXo3pEVPm7B5lexV+P1fJR+9qtTSrzEkQ7JWoWl1C4RL0xhGeZLJJK6Rn0
 f38aGIQS6b+9n8fmImj/MEOj7PrfDcLYHp4wHpPZPjuf/rD5vZED8sP1iDC0Z6FOUSMx9l2ILPg
 Gfbw7yjBe/16YuneVFNDqpPGCsqJeG2gzIIajQ4MJm1wcPT3pvbaX2LSZ/lIC5tBiOjdI7UMLle
 dsdMmniixVSL+Htg1PMnCoA0KDoAGlCSJVUsKbOADsxDHb9DiIRc4m4IlgkwvBuC/xv/Qlz9GGl
 +8E2/AvLu4rQNC7i+LLTOM2
X-Received: by 2002:a05:6830:230d:b0:862:c4ae:7fe6 with SMTP id
 46e09a7af769-8645bf616admr1127062a34.19.1796942387388; 
 Thu, 10 Dec 2026 14:39:47 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:57 -0700
Message-ID: <20261210223840.3536640-43-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-xmltodict: bump to version 1.1.1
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-xmltodict/python-xmltodict.hash | 4 ++--
 package/python-xmltodict/python-xmltodict.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-xmltodict/python-xmltodict.hash b/package/python-xmltodict/python-xmltodict.hash
index 2abcaff9d6..5cdb96c3dd 100644
--- a/package/python-xmltodict/python-xmltodict.hash
+++ b/package/python-xmltodict/python-xmltodict.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/xmltodict/json
-md5  f0a83032fc31c918a8cd9e60cdb46cb1  xmltodict-1.0.4.tar.gz
-sha256  6d94c9f834dd9e44514162799d344d815a3a4faec913717a9ecbfa5be1bb8e61  xmltodict-1.0.4.tar.gz
+md5  05a8671f7ad05aec6bf95f700facee53  xmltodict-1.1.1.tar.gz
+sha256  3a039b00d42d599c1d558cfde30e53b803f3cb4328631b56cd2b154f86998445  xmltodict-1.1.1.tar.gz
 # Locally computed sha256 checksums
 sha256  d66d5eb8f83a0ba21d3dd04318b8817588e8764daabea852d1035e3f07ffda55  LICENSE
diff --git a/package/python-xmltodict/python-xmltodict.mk b/package/python-xmltodict/python-xmltodict.mk
index 583996459e..67d597d3b6 100644
--- a/package/python-xmltodict/python-xmltodict.mk
+++ b/package/python-xmltodict/python-xmltodict.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_XMLTODICT_VERSION = 1.0.4
+PYTHON_XMLTODICT_VERSION = 1.1.1
 PYTHON_XMLTODICT_SOURCE = xmltodict-$(PYTHON_XMLTODICT_VERSION).tar.gz
-PYTHON_XMLTODICT_SITE = https://files.pythonhosted.org/packages/19/70/80f3b7c10d2630aa66414bf23d210386700aa390547278c789afa994fd7e
+PYTHON_XMLTODICT_SITE = https://files.pythonhosted.org/packages/54/61/b6c2324063fb38759ba39902b4e534ed56aae81f19adc5a8c2cfe41dac86
 PYTHON_XMLTODICT_SETUP_TYPE = setuptools
 PYTHON_XMLTODICT_LICENSE = MIT
 PYTHON_XMLTODICT_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
