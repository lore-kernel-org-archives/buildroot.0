Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F710606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tz36QAop;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FELg66Gw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EED6A40DC3;
	Thu, 10 Dec 2026 22:39:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1YuF-H_9uX7T; Thu, 10 Dec 2026 22:39:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0964840CF8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942375;
	b=JxqJeewZit3aVrMcXioXGkWGW/rQ/H3Pv9AOFhvhFw6JJJ+IxPqb47FBetR7ihQPQZnB
	 4Ef3CseBwrQGFlOnlGaKPQpa+qrbinWq9rqpIN5r3f8WOAtd2ehOe6zUYxwRAM/CWN4/F
	 KmA+n1S8yNBfOf26kLe57xakZab4amnr6C5hqHDZk20ZHPdvS/fqmhHkMeeRdSe3gixsF
	 j4vfNml9oMlrOP7azqR9twHP+btMc6hX44wxLKSR4NHCDVxQPybxJ8ytP+K86cA4DrZYK
	 fvtZEjUaFjHp/Nh8F3hse6iXbrWHPpdK9LUBX5yxHS1lImFa2+Mlpgkifd6GBfJwOaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AhJ7QpBNbU1Io8E2VAMW+YSiMErckGn/J3JNUhmiQzg=;
	b=NKdMPxx1c/JkZ+lYbzQ0UL6/qt2NDTy6zGm+ezlXCdbUJ24k8m6O/+4lGL5WKLe0SK3m
	 c5Bo2Y/31GYYk5h0XGxJEV7I2WoExRaJruc8XL9qCMM44jhEq4VsyUp926wz/5WTYNTHK
	 xh680IkX4A898hsbTTXlyHBNCV71nj7sY7hVtkwUEkF0rOJDThxzcV4RiNtj2hKgj0MVi
	 9Ufpp0SuwcqTkdekxW+1ZdX+YbqhYcFG/HNlrfXMzRss8HgaJp1zWO9E6KRt9q+7bHm+L
	 bq6A1MQbg/EyPjGImFhSvaR+PNKqibmUhp7nRNDrznx6DhGTcreYA+OQsTWQ5V/HkVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942375;
	bh=AhJ7QpBNbU1Io8E2VAMW+YSiMErckGn/J3JNUhmiQzg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Tz36QAopHGiplNY7iqr5yA7UqyRFa52c5GlfedXRX31TXR9r7gjmMnmOsjMOhAz35
	 jv1taL02gAS+Y2aU5K+vrIW3kzsemxKKwt6FUH/J+C1rWxf3GX5ZBHvHwJh/4jtQgK
	 1t3UxQVObCEE6Sxaq1hRVAVsuY8oCV/FU/mqrVEcZyNztiTNYiVyY1hRte2QzWmudC
	 sHwggUaQuXKk8ydmhZHx7FjjkFzx1JO5iuFHT1yszocnpHIwvHqHuOniKdmkzYWjYF
	 0zewSC2m0yIbUvmGxse0XvG/svZb/yTODXZRYn3j/4a/3RlYUYy28vPBn/K4Y6aCel
	 UTUMq58cZInFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0964840CF8;
	Thu, 10 Dec 2026 22:39:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EB11364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5540E60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FWf8_RdzMGpo for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E9EC607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FELg66Gw
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6E9EC607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-86428dfb8a9so249589a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942365; x=1797547165; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Sn0QVINyX0NPQnwWQgEQxLMOUoEsid32x85ELXSa3kU=;
 b=FELg66GwRvuNEIiFT1udI43+Jqp61wkDrTX6aF3gR2GrQ7804H6saRXRVhAP307hsz
 2h+huY3W7JAagtfL9hhCan8Hr3BqKZEPpk/z/6a7I+wPZb9t/HGVjFengPjdGWzixUdZ
 7ORQNSgqlBgVzpnOWbUjT4siGyd/oDsaec41HDyeXnCMIieKfi3ZvaQVxzvE5DF8cmG2
 5fhoYCKx3n+nPZmjaF6DcypavcBBXp7JoLcekNhQ7wi1skr7S5InezA1KKxbFTdiO8u6
 yJ34lmGUvVGwXZSgAQenQcmHjgCaFjnMJG5F+X/tLFdH12O2xzrFd4m9zhTvRcR1MM53
 IdXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942365; x=1797547165;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sn0QVINyX0NPQnwWQgEQxLMOUoEsid32x85ELXSa3kU=;
 b=nrjZgLaG4sKgi9wcWja0V33T94Cc2Zo452e6UE3VOuaooKoKJz+awaj69B3sGhu8dY
 eMbfucCzflKXiG5EIJ2h7nHzipobl+zRitjnD9i9RGhmFiNCUDu5ehtdBAZcKDnh5+mX
 fuCZzS/J1jGYBfyE6cAxKqB2ZbuwGZPSD8vVN72/AQoGVSg9a4VkY8t0CDqTpwqSPvoZ
 i10i/g/vj67R6/Ye2yIPos+/4DF+ahHdTkiwN4/Oi5rpyk6jllBA1lkxpRX1o8/W8/da
 on/mxlHqa4CID7Az8fVhcT47R58CUMzoe5WAMPOX/HBgS5fRTRQknmnr+7VIA65kVfwJ
 ZPVQ==
X-Gm-Message-State: APuU4Z/o64lXRlVpv8dmj0BrOCBEp/uYGBsH3gtnL6S6pTs6fH8exvzK
 xMLGMxXwOCHUMSLueslhzHeQ7rpOXyQSdGRG6CieyiXlZnr1V0wrr6J6va/gJFRm9+0=
X-Gm-Gg: AZFdTZegull41BY44rjlpQREnNOVEAznH1g+22srkMXd7t51y8Q6LjCB63MBWkIjo4A
 xiGwp67NDESf0C58RR94Xldh+ZoDx/iciQgyt490802Ds+m0c48QHg97eCVr6Rv5DxNcK/T4ntw
 Rgwx3wn4NUV766XZrSJmW3hkHtPUILrL5IzfgmuuhMIFCO4e27AuwinRIOdfH8n6ZwBbKQhvgTB
 HmiWsl5E38yckjrg9dL3LAATP1vRRr0kL+f3yTcMxojR7/S29AuCHBR/Dneid/n5TCNzHkJxYVT
 HvUs9ZMuM8Rc7UMBn+Oo5caFpLXgW1tuxdldetAxafbzN1iDLYyG5dFYmqfLQoxVmZ8YUjQRmDK
 Hpp6vwb6SLCYTbkYe9Z1sJl/M+1X5JQzTEcuC+vfrx+vesEXIjsmJKnHu4Vrh0+Z8fb3tpRl5ZX
 N4Ql61xDFXXQ4KdLDDLAiCzgZ9Jd9bOmyflj8h4Vid2DGTUdYDO20QcUI0+uqOPZZ566Hfr6x3n
 7wiSLLyQ1l1s9ZgA4kX/VEp2J3WLScZNp6lmSAILZHL1sLPy7vqEIa/nC1LsjaXf2j3Mo1iJeur
 FGTx/Rxup0WDqs0dzbTgRsx0xhdTfuEPqxw/NvhkX78LMpSJ15pq3A1QX8gTk8m7gSLvDtzvwiv
 EyammqD+5Eln+zLLEJfrqWENQ28JRDK1pZoiqiu5WN+c35ecGq176EOvKc4fIJv5IGCNbw67U44
 Ibwj97Zor0/eQ2Aty8CCNk1YHpGqbVCxZbJE4NxdP1cml3DUvNkQYKGdtkMLIOaGOVIdRH82jXx
 ZF8kgXhwI0Y4rboKPUQHyw8
X-Received: by 2002:a05:6830:2302:b0:864:518e:ca0f with SMTP id
 46e09a7af769-8645bf36553mr1144103a34.10.1796942365176; 
 Thu, 10 Dec 2026 14:39:25 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:43 -0700
Message-ID: <20261210223840.3536640-29-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-semver: bump to version 3.2.1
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-semver/python-semver.hash | 4 ++--
 package/python-semver/python-semver.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-semver/python-semver.hash b/package/python-semver/python-semver.hash
index 2f52d57f83..d9608b5533 100644
--- a/package/python-semver/python-semver.hash
+++ b/package/python-semver/python-semver.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/semver/json
-md5  8171b7776361a6d7ee092c54a33b7298  semver-3.2.0.tar.gz
-sha256  adf2c822d2d8908a1dce0121da7da6511851fbd33080e61da8d2ba1e0677e8f3  semver-3.2.0.tar.gz
+md5  1a3f2f5e7d840f32be7f8f604ef67e7c  semver-3.2.1.tar.gz
+sha256  0758c6e930eaa92d1fa6522cdfaed9f1d7d960e969e690a9438bbcf87fbe8cde  semver-3.2.1.tar.gz
 # Locally computed sha256 checksums
 sha256  cc10179de9ced8655d7765bd3a8ac46438a61e663de7cf1c48d502d2baf9f3d5  LICENSE.txt
diff --git a/package/python-semver/python-semver.mk b/package/python-semver/python-semver.mk
index 883c2a3828..47431f7680 100644
--- a/package/python-semver/python-semver.mk
+++ b/package/python-semver/python-semver.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SEMVER_VERSION = 3.2.0
+PYTHON_SEMVER_VERSION = 3.2.1
 PYTHON_SEMVER_SOURCE = semver-$(PYTHON_SEMVER_VERSION).tar.gz
-PYTHON_SEMVER_SITE = https://files.pythonhosted.org/packages/00/72/8b815ec1af19017aa9eacebb242715017d9950490a43319087af7758b19d
+PYTHON_SEMVER_SITE = https://files.pythonhosted.org/packages/1c/4c/2a055b8b795e8df3c21f72a2a2ba0fb5e3b740d70d271add8738f1c67036
 PYTHON_SEMVER_SETUP_TYPE = setuptools
 PYTHON_SEMVER_LICENSE = BSD-3-Clause
 PYTHON_SEMVER_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
