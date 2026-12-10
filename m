Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3A5606A329
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e4tKaGmU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju8QCZ8E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9D5040BFC;
	Thu, 10 Dec 2026 22:39:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mb1X8EZ1OpMf; Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7A6C40D8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942345;
	b=LPUwh5AlcxXUN2KmEyF7OTSvjFdKS8GwNWzn3GWeEJ2jBEqkJabjO6VDifhIarXJ0ZJA
	 OwhrJVVhymULqVXVr0um7VuPcsZzvKWnJLoOxgVaaw4C831lzCpinvoGh7lu9VYz62c4V
	 jsKvPnmgRWBVqcCuO3lxMfOVKWlwheBZTebdtIav6K8u62W8jyIJeLvHjN68NAqs8uH+i
	 eBp7OwUsvhsNaL61q36BHY5h6zW+vAiNGE1c+OnMSXrjfXqRFbdSC4zH2z9muxKnDn91g
	 NdYyuDJ3o9KfI2xoPPxjFc+FIVLOkojDdZtL6KqImextSuI/6zWc5DUqSs+FuZkEEsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=E+5SLYogVfuSSlLn+JAOzPKoFZpCjF+tHHkJ4oXczi4=;
	b=HTEtbqqYbeOwY4wDsJd4kjc1NCCDZXURMxPdBKRbjlXE34BmTMg13wU3wO3bJdO6S6Im
	 Ed06lBtsl0EjcoIyc2S4nuMhosBrY7wFAqO8xJsC1fyYmf1TWHXVtHZ6gdw8XvGaklu6h
	 GDPAWjxypJey6T1i1FDoO/lVrekJ5AV0i3aHXJb7qI3W2i8L8gX6JA0QbFVoyTacW64DV
	 +PdvKGA5pJcUFWGgmPEY5Cvo7OyJDVvZpC+0DPtNjg+2J6u8q5UyG/AJW3wC6Ty4tLBuA
	 3L+HW3+RclN47Dz0NQpGFRlGTwc3JrT+wdYl/3CLu8V552S6S4wRjiaqU3tB1NFKA3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942345;
	bh=E+5SLYogVfuSSlLn+JAOzPKoFZpCjF+tHHkJ4oXczi4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=e4tKaGmUaNUkzaLnBE73Ery5/AE4K3JZ2MAfP3V0aNkbSD2QeYRuTxWCdx3u5EQyp
	 pSP1h6+To5RJoj9ZVahDaMpO1O7CXHordvS9K1m3CO7tEpxGMjwtLYwGl6sVKUSXiC
	 XMNTOsBKkPNDVXPkEt8exf9UgYWC98vBKeRDG1wHTvWLZ/rgJc3eKQYtE4JPJKT3dd
	 pBayLK3/x9AzCDy2w7Qpzth7EEk0BlNtEKT8F/Bd3M/N6w8MB/mb2IDhxrB+I2m5Sx
	 GfLVfUhMHouF1J7TM6ON7wgIukQp6XVry1ShazDEmwimo0gwqSg6grdCtfQcafTnhm
	 UO/euAcuzHQLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7A6C40D8A;
	Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C1220D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2E2A81FAB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RxVbRXROIQg9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7FD281FF7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ju8QCZ8E
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C7FD281FF7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:59 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862b090e3c3so216647a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942339; x=1797547139; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vnZMVhEIuVrJC86GtyY5EDxsbWbRBH7OKB7WDjPABzU=;
 b=ju8QCZ8EiWZcptsa8AdtkFyyL9+npYycxESlm/eTtxwFqFEmE50PIWJvC1q3sloS7J
 FkydywdG1rLgtiRc/vw5bbqEuacLRcxRW5+5Sgj+XVw3we8C89Yy+2b8vZjZTGC/yRfK
 PESjCHpIrIQKThlo0mYD6NEedUC68g0Oig9V8e14R8v0hYue9iDGkt0uBfuyP8uNf+oQ
 KgtY2Nddc0K8P26Zy9O5LjPUYjL1mU+lRMmw2Hbfn5JMZtcqAyni02DZF4wDSksneD4P
 O7cg3N3PgluW0nJNDeCsKvp6VsJbzZHVGbBwagw4ixtp30fO8x2rqD1HCHLi1ORo94gs
 f43w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942339; x=1797547139;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vnZMVhEIuVrJC86GtyY5EDxsbWbRBH7OKB7WDjPABzU=;
 b=Etmpmc3E+Vh5dDgPOnXYgiOhNqEawOr+E5xmwtdWPnEuVtZWj0CLo5GbTg/Sjv+Kfz
 BrKRIzYUn4zudXKdtfqAGSv9zeX/81svPu8XlHN6tht0oGQI35DzLJ5psrzAmLSuYEp5
 WQT9IAJDbmBMIdzP1zTdgkOBcU6qsfBdYRALg4rnpckjNYKhc9p62wK/6CM0m4ezi4pF
 c4YGT6P3po3qnk6Dccc4VRUSn09N+j124TkA+gHhVIz3q0wq5IR6Dq+4sv0P67u6AsCV
 erl3fVeDB9nwmNfv7BM0G+kGTbQGTFCKYEo9e8vjdOFgPZyatLayq4AJVA7DpNi5F17j
 i5QQ==
X-Gm-Message-State: APuU4Z+TovE8kOIV/0/NJEHarCHBHGS8kkOVU1rLJUmxXxYRkxykdGzp
 hiXVERrBbn3MHffQx7ho1MMZtgYTAiT1lTv7iyGBg/GmRArVrXBZyLyJMOsUbNxG1vM=
X-Gm-Gg: AZFdTZdVrmsr+YJJLiYHac/s0TKSaoglbmW8N4bYhFM7DuyXLYvaUUtYz9GS1rnwG8m
 /iX2kvAXnAOellaHZ212h9BkymYKoQCZ/TGLm7QpAalslXfpRaJpR/v6aBNMUPV///k+QY/YazN
 4jcYOodAR3gZEIGXtFTM8nmfNLSXnwkr3znAogMzHoEKN/nMIK4t2rjCTSdmK+9vOzLE/UkZo5A
 mIogUqfweaLbOnxPmyLKbgZjzd5tT+4HtdvRvUYRKhmy5hek/wP/ouojyo6Tbyvk2WyhklACyS/
 1nabMKRakt4uTOKYAcf0i3V4DVyrdU4Zpy0sie8PwGwYU+XswM0YhvGwotenfUMFcMEhVlyVGuP
 sjwSQwd7bldW/es5fPQL+3CP7mkqJ1CwPlKPs9sPxbLbiuJxhvzMns5EQAYK+aosJ2zqOd53e6/
 2s5C8NjPJOJXIkjvaUAsiaPK7aa/uveAppblCQjtcA0aebQ5prTXKUVfwdUcWqbHzRsMhEu0c3z
 v2yQR8dA7JRiJPULCppFo1S+9aecCIA9as+UwpWkNpB0CSaaNcMA4OSx1z06k0R0Mt8Rthzsv4u
 cIWe8m/7z7xOkLv6Tp+QGHxvMoevum9maSAZppzW7VfkBP5ZivaPfOyIux1kAClDVGrxA1SKO7d
 JREmibuuUkqrSb3X+IGkNSyN4JAu9/9ZGWlT+qYMhL0NRyGl428ZELL/y4bmJqatP1cFoRCg/WM
 VpVKxio9x/kXgIcdYwrmfArU3z8ZcLDxPh3Axi9S7hWblmQ0lQ+gjgYkYye1yCU+xkf5ATx0+n3
 olAtUyTH9w1laLfxVdgmf0nuPeyOOqY8anayfuufiyqZg==
X-Received: by 2002:a05:6830:2308:b0:864:9d4:8397 with SMTP id
 46e09a7af769-8645bf361a6mr1077243a34.7.1796942338756; 
 Thu, 10 Dec 2026 14:38:58 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:26 -0700
Message-ID: <20261210223840.3536640-12-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-google-api-core: bump to version
 2.46.1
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
 package/python-google-api-core/python-google-api-core.hash | 4 ++--
 package/python-google-api-core/python-google-api-core.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-google-api-core/python-google-api-core.hash b/package/python-google-api-core/python-google-api-core.hash
index 3d9ae90a5a..19542016f2 100644
--- a/package/python-google-api-core/python-google-api-core.hash
+++ b/package/python-google-api-core/python-google-api-core.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/google-api-core/json
-md5  224eee0f680689c74b802dbc612358c3  google_api_core-2.44.0.tar.gz
-sha256  5ab9a396965c1227d7dea4581e562b7018aa2bca96d2de0be5eb70dc9c8ab3a1  google_api_core-2.44.0.tar.gz
+md5  769fdf424d94edf972ac5c60799e8414  google_api_core-2.46.1.tar.gz
+sha256  38799a020795873a0292d5a0a9d427639f35d817c42e43d67de06c7cfe4b4b4c  google_api_core-2.46.1.tar.gz
 # Locally computed sha256 checksums
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
diff --git a/package/python-google-api-core/python-google-api-core.mk b/package/python-google-api-core/python-google-api-core.mk
index 56d83df8df..72b284230c 100644
--- a/package/python-google-api-core/python-google-api-core.mk
+++ b/package/python-google-api-core/python-google-api-core.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_GOOGLE_API_CORE_VERSION = 2.44.0
+PYTHON_GOOGLE_API_CORE_VERSION = 2.46.1
 PYTHON_GOOGLE_API_CORE_SOURCE = google_api_core-$(PYTHON_GOOGLE_API_CORE_VERSION).tar.gz
-PYTHON_GOOGLE_API_CORE_SITE = https://files.pythonhosted.org/packages/72/ef/63d89cb580f3a42c51db53b3d151352aa61b9c87ea8cfdd8d24ee6caa09d
+PYTHON_GOOGLE_API_CORE_SITE = https://files.pythonhosted.org/packages/d8/6d/435b9124a9fd9f93e81c305648266221ed45c48266e19e992b659f7037b1
 PYTHON_GOOGLE_API_CORE_SETUP_TYPE = setuptools
 PYTHON_GOOGLE_API_CORE_LICENSE = Apache-2.0
 PYTHON_GOOGLE_API_CORE_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
