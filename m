Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7C8606A32F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gJCzd9S3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7R4E2XV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 666BA40DDD;
	Thu, 10 Dec 2026 22:39:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fs4ArMpgDRg2; Thu, 10 Dec 2026 22:39:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CECE40D8D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942369;
	b=W2jJCbTotJ2Mh/eB1EMUmb5lFCTDLXfvFmbcH+UXDoHrspcLq6x4NyqqN8PmxP2y9sLm
	 T6PiLwTaUOS+mhsLTeWKJn+RoCBz532HEtyRTHJSZTZLllcGkKbvDmHbj7HJ5ujOI2iCp
	 zXM0lM/MCyrrjt43iYdMBXTxj+7aYoRChgKBHx5feEhMkoJJlf4tMm3G177GOpyH0KPku
	 iOMC5FOEEh3bsaSRcsiU47fhLvwhbSBcwYJrjjjwmh3gKPtKb5/ShX0B5A49TcKcq5qLm
	 K3VHnS/q1yiBo2pHK2s/qNB0tB/0zVIjXcVbYJAC2MPLF2Q9dc6x2QnqV4dhobFu79A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942369;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LjcFG7+wDNKCLg2gLHN57ZZJrMo1KQfjDgcNm/bcl+c=;
	b=E7PdVgscl51EHPu9xznCafjNu5mTDq+xPjmDgLGltbgfgd0vy/hhAmRW9P62Mj4AQ9cU
	 /6GWmQv/YgF8D30JjuBJy8+LCZDJ4UFQAHEwIkWnia9oC87P55SVgsN6IKb9SKQa3BDXa
	 5fGci27RQMyTOWo7B5dmw4LLEQnufUKKIvovp9nW32W7MZtEYoUkXQS5lvsbKGjJ0zP4t
	 jOcoX0K+tJ4OCV7uFit+KaQWa8DZ0sYkLUbhT3xtEyOxbEATyAdqIujoK6dg+s8m9mGEy
	 xny85sKYVyRpdjNWeuLIQsOPuO/FZlWnhtnKfe/fruvLDcI3jPq7Tam9nlzaxp01yEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942369;
	bh=LjcFG7+wDNKCLg2gLHN57ZZJrMo1KQfjDgcNm/bcl+c=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=gJCzd9S31TcbVvDRv2h4gLHaPzB4Ajblf0+4a6GVBESNGbi3QSRKw2lqia17Kup/F
	 IUcf09ZusrgOGYqc17koMt6zb30ej/h01kr/SrBFwC80Rs3GDwfMtdh4UnDqQ9Rj+X
	 uoYZP87DbIGVQ1ImCBOhPE5EFYIG9b1xnm91UyC3YTKeZE1A3M4rMrOzqymm0Adk/B
	 Uynx5mH4f4Uz+4MiR/QeCi19gQOYWFTHev3g1KYFzVXLs5psVAPIWJ6dlOWXZoUFN/
	 ge5qzAmTNJeR4TeO/+re9XLLHttFnCeyhYXXiGLVM/VCzZKAoaNSYaZPUZ++oag9fj
	 3OQUcOlGOaKeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6CECE40D8D;
	Thu, 10 Dec 2026 22:39:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ECE1AD3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DEECD40662
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Frg6sYkxgCC4 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ED80640658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=J7R4E2XV
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ED80640658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-862b98b2e47so186775a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942361; x=1797547161; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xZ6X89ZyjVIvQPBrh5X6CWERO2jNH5S51QJy3Rh9jRw=;
 b=J7R4E2XVd69CxFS4J65Zz7iNstiiCwJjfo7KEKCo2/7eDrSRDHf+O+JBpJ9xndH+45
 iQJjVxhIE+HyEfYCp5aNZzo1FEMGXuPvZKXKR8k4UFjxzdKT5l6RWkughsiJ9zvVUeRP
 pI7tsT7HhzlIzGWQxNSilvfm0l0yxlNqIm8Q8jSwmnLmab03Bb8MCnU32tyWQrTUw3s2
 CWg7uS0kWrRGWkRttLiDK7ShLfrz/QT87xT6fBOefcqR4h5dVCyr/VZrOEtEfQYnYw+q
 G9tQ9BA9v5GwuFXeN3Ieqppk01gJBE11GUw1mCkFwKwsKSmYfLDmx9mpmjuscKNzFoDr
 sL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942361; x=1797547161;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xZ6X89ZyjVIvQPBrh5X6CWERO2jNH5S51QJy3Rh9jRw=;
 b=mqpFO992F6S3muhCIz7Il2L/wG4RHbe3nRRXI247cAV9hhsLwLFDoJJn0ny3xWExRI
 kSFr1+LsVc/7p9Q6pT2ig9SSwgwnVSwyfeXbgtKgFmliR+M+0zwVD9K2SRYPv/JMIhCv
 J7f1Z9Hpgc+37E9zwUI3tAznrKLfm3XaPTbr3Vh3ejIPyTmt4A5aY00/F2X713GkZjj9
 tJ8AytQewBQXso5YOnxvMeD9XnUHV6739rKfvBAl2w4KVRwud6TI+U4jHTNEjfiYAbPw
 mwDZ73cGYxFzTIRKfEizY0hYWPpX19+QUGmn/jHPqdZgYAfWQfDj4splzuZUBTH98cMS
 MjjQ==
X-Gm-Message-State: APuU4Z+RZOzu8+TQSECbyCFeKKRiOw8gt6UVVJxN2OKS8DyBbN7JRQQE
 R5y3t4TMYwBvgMEru+1YPdn/BmljXFH/5EYJLwDWjaON5SZYgs8/I8E348CGYa5rj68=
X-Gm-Gg: AZFdTZe231mYJPYHTJtw0MTohj2WUrHujJBdz6tshbvhAehGTg35pNY9kxZ1qd5UEvr
 ztNA57xZC3hhu1u5zENa4fUCMkpMPcWZxi6lD8yY/u77cjA913VzG+3md4Z0K3hP9eCkpp3p+ai
 ab/DqF2lL9tL7QijhxqzSmBXxITjPgtkNP1DYViti6c+BmFPX+eecYXFpJ25axiCWibQ2ew/LAz
 6geAnuJ4RFcfJsYDJT8k555oa4FVyFP2NaNh3DxJ24TVNY/qhIo21ps7RKu3gcp6wVu71ll4Bwx
 G/xuN8sQhHDjjOf/NY3Mpxlx5IK0+deIaVutCS81jGBHto50OUFmrLR20PYPBiDw1pq1g6fd2BM
 daJjnhsMqo2GvKEZ93ivgJfEjfXn7uaJvvvNZ3LGe+ZOEaDJ0QEBLmCzRAM/84sWrGoK6SQ+YTn
 IEvOjlx/RfdyiybVewvc11WTlc6rcwZX+BKtLgYHdbrVF1AE2tv7E892Fz7Ax0OlGxsH8wLyshs
 KAsFjNpM6UUW8djk3PuYte+wSyvq3H+UpB/vWnGw+Pog3vzIRHazlcjlLq8Jp7MvMBghRU++zue
 tLOPODuFR/g/bunUD7A/midJzphd2IRDPtZ2KNcOhnYqK6AbiS4UaflIC1ilNAUGrUzgM30K8tr
 lS+PiQ4kOsmjUhUuJanlbMzisdmsg31q7AR83a+L6Ox4uBqDH5rY7aC2z//m+icmINTGSrnCwye
 EycR/o4WnU1mW/k45AOWV7ePJWGjiMUR59kLGFDNL9Ty2YOzHShlwsq8Eady370305ZyJNDnnQ/
 g0PBp38TYQfpIq2+eh2d9tkrg==
X-Received: by 2002:a05:6830:4ac5:b0:862:a48e:24d2 with SMTP id
 46e09a7af769-8645bfb7334mr1064582a34.15.1796942360834; 
 Thu, 10 Dec 2026 14:39:20 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:40 -0700
Message-ID: <20261210223840.3536640-26-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pysnmp: bump to version 7.1.35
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pysnmp/python-pysnmp.hash | 4 ++--
 package/python-pysnmp/python-pysnmp.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pysnmp/python-pysnmp.hash b/package/python-pysnmp/python-pysnmp.hash
index d9adf57b37..dca890c55a 100644
--- a/package/python-pysnmp/python-pysnmp.hash
+++ b/package/python-pysnmp/python-pysnmp.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pysnmp/json
-md5  d655bd4fbb19c466cd0cf59fc5bc57ef  pysnmp-7.1.34.tar.gz
-sha256  611396f52c4f38aa13597da57195078a6a09dfd1d86ca776d1fa0ef65c1475a5  pysnmp-7.1.34.tar.gz
+md5  b7a9b2b3aa4763de27a383ef5244f398  pysnmp-7.1.35.tar.gz
+sha256  e45beab8c1951ca60863d55cafc7ecb40efbfdbbf196b30d4ac483d20fac490e  pysnmp-7.1.35.tar.gz
 # Locally computed sha256 checksums
 sha256  aadf5d3f4d90a949f05e2c185b783b877efbf625874992c361f70a536bed83ee  LICENSE.rst
diff --git a/package/python-pysnmp/python-pysnmp.mk b/package/python-pysnmp/python-pysnmp.mk
index 8b7f347c79..45d487e07a 100644
--- a/package/python-pysnmp/python-pysnmp.mk
+++ b/package/python-pysnmp/python-pysnmp.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYSNMP_VERSION = 7.1.34
+PYTHON_PYSNMP_VERSION = 7.1.35
 PYTHON_PYSNMP_SOURCE = pysnmp-$(PYTHON_PYSNMP_VERSION).tar.gz
-PYTHON_PYSNMP_SITE = https://files.pythonhosted.org/packages/42/03/d9ae0f66fb66080557cd3e49319000c09740c4933bc793f70eed93b4d082
+PYTHON_PYSNMP_SITE = https://files.pythonhosted.org/packages/b4/6b/67853a484a42210033d7521fb8580c69373efac61d4f7f37cdbfd7f1556c
 PYTHON_PYSNMP_SETUP_TYPE = flit
 PYTHON_PYSNMP_LICENSE = BSD-2-Clause
 PYTHON_PYSNMP_LICENSE_FILES = LICENSE.rst
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
