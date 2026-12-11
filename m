Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11006606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TjncZlQg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k61rWAlW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF2BC811EA;
	Fri, 11 Dec 2026 17:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v_gCGkQ4pEnY; Fri, 11 Dec 2026 17:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0297381067
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009103;
	b=av3bzwcY5IZvqF1yk3U24QWnbD1/oTNIoNSpnAMLCafC8NrtpRN8luxarY4M/xQAEZTu
	 qH14skf22/icoFuCoi48wsStTvoLi0lxTWMjzh9VCRTgGA6P5o67wZRO5GbN0KsMyujc+
	 ur+N+Elc3vh17W4FkcUCE7A33mu3sI8tp1UmStWEd1YTz5i/hcu8uf7FEKGbZLECFpGv+
	 DdGyCVW7GZFbEnEKb/5EtnZTeQ/CQH65X3rs92rNGjZK9EUS/t6enLipMnXciBV80C3w7
	 Rk9faTHBN35+crznBbTmTWW9uUlgBJYJJVX+UStioumYvxTcjXcy9ojwesZW7ZMFE1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=axIBA8JJp/E77AdjniuSKo9Fsg6tYGLM3oQpi5AtREk=;
	b=VTu8bG9w73SMPwIKLga8McqEXbuYPFk2v6YVkp6jGfIhx59pf6JInkWGenLlGbplVtD3
	 MVd24NHju3CDJhqlMlL4jn6HmWRH9Bs7Vf5sKn+pG5/knedPooE7TfUrVfQKWXFf3yBVB
	 /XEnGy13J98X6JZacx0QTBYomhljjKO+DXTO8CarKHbkQXRKr4naesTVg+Q9A9500PnT7
	 cLLiGqBEZRs6pm9OYKuXMS1sBe65EJNaOzm1AGQVlV41i2rnsTzzmsedr18meqAjx9fJJ
	 c9g/sj+0L6ip5b/1AMCkmr1Ss2gA65iDxPScjRX0ngTn6snPjZ1fySN//8BU8RnkfMw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009103;
	bh=axIBA8JJp/E77AdjniuSKo9Fsg6tYGLM3oQpi5AtREk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=TjncZlQgu7eXoYxXM6ld7JWitW8KZW4VPmTl/JVwSPuZH+kyu4N+tWgR5T44d4W5F
	 2bRggABtJ6QDFz3Ixa1LGGzfP9hn3U6HcPLjPiUfU8y1X2jgANr0uU6sokDNAs7JrH
	 vQHM0dNAZe0Lhh9+0Wx4CN/tTLclabkrjGFs0RC2igG20SNJuKSsWlCdA/NBdXwnIi
	 P9m9Cg+0DGUZd545ffBjNiAY1KSqmS9jpiOfcJoZbx2OO1roq4g8PU1eoyvVdB0zUc
	 5EWH+zhAYUJuO1zVgzM0IQMu/yZX5yGox9Izq4ueamhGeroGnkC8rDfL1/1JG1hQKD
	 3sUkrolrCkzFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0297381067;
	Fri, 11 Dec 2026 17:11:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA4422FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE1BF40C35
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zQNvZjzCeaKE for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE05240BFE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=k61rWAlW
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE05240BFE
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:39 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-862aca1ed4dso480745a34.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009098; x=1797613898; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tcY4UgtpXM59zZq6rh7Cy0kJqJ2jZ0keK6vVP26faaM=;
 b=k61rWAlWiJlhZkLYKVzHEe/Wc78pV2UnAFOwpdJD8c8q9NDUJOnzLcYuXM5b6zMmsf
 QTOgCW6DlO9BWN7RbVDjpgelqv91+vNCLKk4eQFKdxs+x8y4uprN5r/gJ1a/ex3lC6aV
 rCy7AsIzCM+5cGfXma3IMzjQT9z3JkY5n8nOm1sJU/v6+zZS5rtEXTS9zaaexZ2gcoz4
 ciwmWCrX+dUpfyP4yPih2nzXROy9EoWYdUj2f35U3NIbzG8Jhoz8vcQumiJnkujm8bOk
 sSQAooNYi8nD8yuv9FYgrpc90Gc51dEqDdH1LgnS4WGDmJXM2/Cxlf3Y+X7OvwR3zAFs
 G65Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009098; x=1797613898;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tcY4UgtpXM59zZq6rh7Cy0kJqJ2jZ0keK6vVP26faaM=;
 b=R5EFOJw1vrokzdxu+KXJvaMjqQvhe7rd0iTJN88nEvB++1CDnDo/a4dop6lfrpUFe3
 moWRWy9Rz/nBNP51DUBYvCtfQ99MFyzHw8E9jOmWDUJVb/y1m2k7NIVWiZZzUECTOx2A
 vCg/fE+itrJjbLVrLsL8sUaKTAPb45Mn4iKr1sxeFFagvnNjAyQXZLIki+d9LnT3o83b
 GUDKVWCyzB81k2Q5qVyzSX5OUSdA4/AvASbsVU5UOjEWq08Rf6zboKopZin4UWaj5bE/
 BTuQ56nQ4TL/MAJBUarc+uRvnj040mZHw6To/gAVK9kTMpQNPIhcNbyhlFxwEJmiw4Tc
 7p6g==
X-Gm-Message-State: APuU4Z9lKvty/+mZrDUTd0XOSjcxQlDnY2ikNT+DKFTsXDdBHFEVQXB6
 Xyaw/gzSV8JTe0eajqp8afyiZNBhBa99MDk2ZiuzF4XsAF1vrC/vCSwaZ0N8hypJUiA=
X-Gm-Gg: AZFdTZcF3t1lLKuIJc3ezkMRYKTchZYLSJ7LO+j95tFCjNY0plM1MqZEBCvSFGsRl3A
 J1GKZnyRtG038shkEOVmc6iVMuSdAJSOo3pAfQTFDMZwcKyMrQzIH0DEZT7P1ZAPrTS9gQAI49l
 I94pQlsjcZ/mjbs0ghjPD7eva+z3t4LdZRIcltAg64RY8FlfnzzDVjyITpUjlg+0aCmp6o6nuDR
 WTmb/1ql+1WqKZpq6t5qEAX2J44u9SegEae6V2koQz/PRVw/16gD37clGEwtUagiRl41SOYy8Z/
 TSiqY8OLPJR9JCk0doHsWk7y8JOXQts0UClvHlFwsousmp1uKVOjcC5bab6+Vrcdhx8WxPnjBph
 kXokbNjCBbZ9XxaFdWZ/masATil4uL3ma7phjgmtaBfLei9umOws3Br+j3iYwHOhwDgr3VHP7VW
 zHtOOHgqU02nXtiw/qq7gQ3KuqFyL3/MTbC8VxT7Nm2O5DvS98UyWoiwpeJILfMo9+9N1QqHklm
 vnxkAVZ3TRUMZIJ53fY6HZ6lLVhhzhegtYD2az3hPrtCcIaw8q8PRwg2vTPfJUZ9Q2HQI8t7uS5
 6vtdMIpsmBHt3RXXtN7dNWuCBkPKpuuAE8IA2V+X84s/vG6Poqg3YozhrAuLWWATfOV+3lfPQ2f
 sA55VJDXznNDaAtoqEk9veHHIT85/kKaoi2RKyjr3Y7E155skEybQrkWTzP1bid5WWmV4LsqfAh
 LoT7K1ZotDm2DiajkIP57vfnsyiGsMAmD7cvvnf03fJ3e60TaYlaRVVaLpBIgUE3Xjx/5ztdqsq
 zGn3MZIoPsl3AYFkEGHh56haw==
X-Received: by 2002:a05:6830:4421:b0:862:bb95:4137 with SMTP id
 46e09a7af769-8645bfb3c20mr3444557a34.12.1797009098150; 
 Fri, 11 Dec 2026 09:11:38 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:11:21 -0700
Message-ID: <20261211171130.3630445-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-selenium: bump to version 4.55.0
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
 package/python-selenium/python-selenium.hash | 2 +-
 package/python-selenium/python-selenium.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/python-selenium/python-selenium.hash b/package/python-selenium/python-selenium.hash
index 70e2f350a8..ee080ae32e 100644
--- a/package/python-selenium/python-selenium.hash
+++ b/package/python-selenium/python-selenium.hash
@@ -1,4 +1,4 @@
 # Locally calculated after vendoring
-sha256  f52fa61fe6303387fe04410f240c1ecca834e638480adb84e9cb8192748a459a  python-selenium-4.54.0-cargo6.tar.gz
+sha256  07b7114e7fed5464b6b58b746734ef2d0f009340d6092639b4c26d04bea54b5b  python-selenium-4.55.0-cargo6.tar.gz
 # Locally computed sha256 checksums
 sha256  307012b4481479a56605420e81db14686a0274d246d06d224c363ee09297d330  LICENSE
diff --git a/package/python-selenium/python-selenium.mk b/package/python-selenium/python-selenium.mk
index 017396a1a7..1239c5a6e9 100644
--- a/package/python-selenium/python-selenium.mk
+++ b/package/python-selenium/python-selenium.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SELENIUM_VERSION = 4.54.0
+PYTHON_SELENIUM_VERSION = 4.55.0
 PYTHON_SELENIUM_SOURCE_PYPI = selenium-$(PYTHON_SELENIUM_VERSION).tar.gz
-PYTHON_SELENIUM_SITE_PYPI = https://files.pythonhosted.org/packages/61/85/0afee315a9a53d7214f2e00d16386874504847a15e8d7de31ea5ed17146f
+PYTHON_SELENIUM_SITE_PYPI = https://files.pythonhosted.org/packages/92/ad/181733c7ffd6e638c3cea4d710adc29f94345e1ba952510843b555fac87c
 PYTHON_SELENIUM_SITE = $(PYTHON_SELENIUM_SITE_PYPI)/$(PYTHON_SELENIUM_SOURCE_PYPI)?buildroot-path=filename
 PYTHON_SELENIUM_SETUP_TYPE = setuptools-rust
 PYTHON_SELENIUM_LICENSE = Apache-2.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
