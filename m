Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54194606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MWR4R9So;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8GggRTY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2907140BDF;
	Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5D9mn6ObtTIN; Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1BB8740D41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942351;
	b=MWbaoelwyJY7SUie+NyFE1wqqrQscmUqDoiw4ZnLD0YM0Mei37mJ0cFEpt4U6e9NDgqQ
	 FPrlya9X8jTA3rXACq1az+ydBVKFzC6lGo5BCGpDP4+KFScXdkGBmUM/CtMUOSfMBDu1W
	 +ScrySHyQPfSKvgvZLahiZDsqXU3yRJYJRnxdRgMBfCs0oWxzvHwLrbWZI27J2+zTzu7M
	 esvrPUBWaLPspnASmoqy4wZbD5HvMlzB92F1eby1DEst7yokiiyyHppOyiG975243NuMf
	 zZyT3C1zpA+zMgZzFSdxnbLz81m9Nt7UI2jhFMuIAmPOPkPagWe7CXRDmwwWwDg26Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942351;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NYNZAd4OZrapiiSW+nL73H3sO8hGhMBrJGiReOlTZrk=;
	b=rNCrdBqO6xShswqVvhTWHnDfoCvpABV4WxZxFAlmoegQdtmEiLz241TyyuBo5SVJUkgA
	 ZSWgr5zgVa1jwbuKc3lUL0duqlzm97rET6pANcm3/dsr0NokqoxD7Ulev6pAU8jfuednH
	 wrP+bdMgwrU+eCpO5r5DYInuFiT1rwb7e4CUGlI1/KQS4QxKyfFDsSvYCUjED2mro79Gp
	 1NQFW/yUPiCOvL9IbWIib8T3LI5G1Qp0hysJCtureBR5OnZU9aX/4LGmHMx6lqs2MyyFW
	 XPr8YB7aEfUiDzgF4kuutDTfDk3ZN/zAlBj6bLHTgQZm06UksJkKxBeQHwelqO1w94w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942351;
	bh=NYNZAd4OZrapiiSW+nL73H3sO8hGhMBrJGiReOlTZrk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=MWR4R9SogjTxdPb2rW/79X/yy3oO/6hEpg+ZF4ctwbI0n++nbz9YRmokIWKSqMIor
	 FDISwjwgQa0h0zgvNt75eeE9l75K5QXMxf03c5aUt7LZGfj2xyRZayDo5kMyspbmRs
	 exyYpmUKc+L6PNyayTrH4X6EyAoHX1ZUAyITN80k2iohg1cZbn0AesrXe+7Y6GebNx
	 3oZDX87aEpJAGFrFzkqfaf9Enz/wxUxqUcLHzXru6WoVapE48nFGn38BiI6OnEIaUz
	 3h6NcSVAOpJtR91WGVr3lJ+6GjyQITPPRdxWgIYu/+IKT8HmZ3B6mNHeJ4y+uJ+PCa
	 +wXJ93YROdBJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BB8740D41;
	Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F579D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 816D160B69
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6JMfY655RXy2 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99D7160B5E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=y8GggRTY
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 99D7160B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-716c0217635so172889eaf.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942343; x=1797547143; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CkcGQf5B6Q8Q1rChq1kDhh4pOVEqQvs34KNTjyHF9z8=;
 b=y8GggRTYFpYIb2arN9JWniUlb2rb6A87Hx9slqonBdnwEcePrBLHaoZ3yGIRlAom0Z
 tBfsGO3roOkQVpjYMZJH9+NbCyH9rvsn+7aAGIkanJALyBdR+ChEVPcRvboqbwMYq8Yl
 TBZRC0A85HNZqmBlNg+8C7BwTkokJlOMdoDIIHwGB6b5VeVmP2XX2EATfrsGv7HSqCX8
 nAcskEYP62ZQBHI0U1qTFA30PtU4Gh0tHshhJt+7z+nVLBi2+eMOy6qLsYlavQP4PfTw
 dHN1xjBCFnAU7ROiEHhhCTBlOoldI7QlA6fEnVOrTng3jlSoYeyOwM5ZHx2udWqoitCt
 KPhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942343; x=1797547143;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CkcGQf5B6Q8Q1rChq1kDhh4pOVEqQvs34KNTjyHF9z8=;
 b=xqRrE4j4qeTTZmaCb7tpYAHxb9XOEYDf8WC2xNQ3PNyL7lrWOdh/fUXm1OHoQM+AD2
 5OVQZy3uLjIWkBjUga2WtDcQaH0es8cIzr88JJi1EpVHZF2y9JMaK5naES9vAQNNJIaa
 HCVTsDfhWX+YsbR3PHN9hQnEjClwIIUId+KWZHXJ6xtk55EETMwok5S5j2LRk7OKq02R
 rVN7Bpk30akxWzwWP2MGLLsO2ZY/Su9oEI5m8EmI3008FPlc6LN8paXi2ydgxwuaxwt+
 eUTQwPDElScR0A3rfPL4zJZ4kh0hHGC+rxUGtG4D97PXFEVyEPIl93R0K/PNahCKLQuF
 Oc/Q==
X-Gm-Message-State: APuU4Z+naK6vnP79W5V10MIajeAN8An2ZaohWWuP+hiiynbim90f2S3i
 0fKOPeWztb4lTXbwg3hziN9zYosGbWgF6Ytp53IbJmmFUdJUaWD6QfwWmQNRX5Xb0qc=
X-Gm-Gg: AZFdTZfwTp3BLWLpdF6eZzwjmTxWPncdWL0NgaNPG/ySLCul+rgPCrNxj1YCKrPJ7S2
 t+SJhz12+33jhPJKDfoxdxkneP4Fav0sP5uhgAfuqg7xZz73ET+YPOZNdVJ2HqYnyDd4nJP0YQX
 J1PrprNEGiQ+gWM6wdhXrdbexsAH6Nytjexzn9TG2W5gU/hzr3PZVkFJD+7nQ7jJVGz9/lUgu8h
 Jg4QEhHdl1duOz6Z/OoQInMSr5vZ3z7gaRAuRFHvWatXjhH7ynQMzAD6/DshIv8/PgnudNeQnGb
 uN/id+NrhYTDcoOHKyYLQJvL8H8Qlwj4XFDH/qKpEmpImRpGOtapLbnrXXFhxJIOI2c+YTzvtMs
 mJkUCgOAG7yqEslM/BGM6wYdJwmrYByNqtQD4af2KfqsYNmnSeI/QzbiBmA2Z2KsplvRyqB9sqJ
 a7T0wpOpFJvzac4GhGGIHruxvDUrYczugksyKi3eVC8lNS9egwq6vbG6z1GngpF+LMH63Ksnq/Z
 aA99ufgVa0vptg7dVrottN0klzcE9bdPNdGcsOQA8+tWmMnxP7yJ5+JjpOZNIxgq0cL8urk+DtP
 DOIHspyx8RlNHXLEr5pQfKGEcvSsLDgX/W0opMjGzb52/Nykz3jyzalqiavggKyzgzADW8KQg+9
 uAoJcgkXlg6yqkdxD+qmE2m2gdAXnWm50wyhn6kWOjjrYXd9WI9Q+jkl1NmJPvR9MWhUlJTjQfA
 XqMl1li1cbtYRn7Mezlc0ynnEZI9+V6zUFKlWAzQDywFKAQJ/QhXT84rFfXPXbbVPalyIPigQFJ
 KyDF+rLijSfwbLpmAXfHavT
X-Received: by 2002:a05:6820:1995:b0:71a:ed81:a2cb with SMTP id
 006d021491bc7-71c4c785726mr505914eaf.61.1796942343408; 
 Thu, 10 Dec 2026 14:39:03 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:29 -0700
Message-ID: <20261210223840.3536640-15-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-idna: bump to version 3.21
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
 package/python-idna/python-idna.hash | 4 ++--
 package/python-idna/python-idna.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-idna/python-idna.hash b/package/python-idna/python-idna.hash
index 8b3abc23ce..59bf4d96be 100644
--- a/package/python-idna/python-idna.hash
+++ b/package/python-idna/python-idna.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/idna/json
-md5  922e0f674e2ea8035ae7bc07652677ec  idna-3.20.tar.gz
-sha256  a7db850025b95ded1eae8a46181a1a6c56c92c96f0e2b005d9ff8dc0210cab44  idna-3.20.tar.gz
+md5  83dc2883fbf488668ddd4e08148223a4  idna-3.21.tar.gz
+sha256  13c8b14853c5c336eaab526f3390817e9c8fcd8fa175abdd1a7480a5c94f99cb  idna-3.21.tar.gz
 # Locally computed sha256 checksums
 sha256  1a9a4f0e3d479a27240ddd59a9137a66ab4a0f9dfdc8ca6188cc0bfd85187f04  LICENSE.md
diff --git a/package/python-idna/python-idna.mk b/package/python-idna/python-idna.mk
index 2fa18ef541..bc51a6008a 100644
--- a/package/python-idna/python-idna.mk
+++ b/package/python-idna/python-idna.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_IDNA_VERSION = 3.20
+PYTHON_IDNA_VERSION = 3.21
 PYTHON_IDNA_SOURCE = idna-$(PYTHON_IDNA_VERSION).tar.gz
-PYTHON_IDNA_SITE = https://files.pythonhosted.org/packages/f5/08/8eea9d4b8302028f3abb2c0813953f7aec26d33b7a8960ed760e65ff29fa
+PYTHON_IDNA_SITE = https://files.pythonhosted.org/packages/7b/f2/49de8a3ad60ecb57466235a74f9446cf644604ae187b9d8bde736ba95a62
 PYTHON_IDNA_LICENSE = BSD-3-Clause
 PYTHON_IDNA_LICENSE_FILES = LICENSE.md
 PYTHON_IDNA_SETUP_TYPE = flit
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
