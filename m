Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E72606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q+MTjp25;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzIoIcKL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5ACF260831;
	Tue,  1 Dec 2026 02:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0HedD_kJJVI; Tue,  1 Dec 2026 02:02:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 12A2460858
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090546;
	b=lsI8U2KQL4saYVYteb2jSP2QFvkFqRJV0JCg3Jq5xY1D6lpG7SCdOMGQwtaI9qg6vd4S
	 2ujAqmRIbPI/rbz6aXWoBflDLylYHcE2tG78el44VB5ughCRKAGiynyUCko06+OYbzNk2
	 wRHOmBT9BtWkct4UTr23a/UE41ggutaXrvlT6oY/RRIPSWdumrU8PVA9s4IiIkUuiwuZn
	 z3cvkZaNJPYXsyK8gJZLY2KzQvX4XOojezEslCkFjOUg/lGZeZyEIKowlC4ckhn9OtDte
	 4YwB7VoPF2r5Zozc0x3sqhD1wy1czGW7Eojdcj6SL8xgeHS5Y36KArPijzfiBpRo7uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090546;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/tranzaokvpK/y+zQRDig9zI+wjiEArBDNzMUiSgMr8=;
	b=K6BOjaZbo0emibVJazp+GtYb5OFv2mraIezsRw628Ibe1fkXfR+pm7SEdKk26v/gtXOU
	 OI7qb0yMZ4pNS347yoi6JdDkmRblm3X3jJ0kyNMcNvrH/S9U8c91rxI1CEflC1b5QX/mD
	 m+7vbi8L8eO6aot1jrjVy5iMQm1JAj+fMvKZ4R8t2ipqNy+JmsPmuZmBZ6RUQTMIGax/m
	 ZJSXIA7tziqS4w2PvAsIHW+XPNKGlWq5IeulHT2IkoJfe2SEzacBop9c9ovQWIID79mhn
	 7j9lv0Dr7TBCpXnZzNYPeFpn1gplHmUTrgH891G+x4DUFJv4HtHVbap8H0fUBCHQTWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090546;
	bh=/tranzaokvpK/y+zQRDig9zI+wjiEArBDNzMUiSgMr8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Q+MTjp25ubA3uQk3qTpgHgKNODprb1lXDvlKIZNOVew4xCuCPlHjQ3YSV19haBWge
	 6ESOl7E9uf70PLXeMzDtY8bIyH8f3tsKRdjm74EltZs2cflpaeAPUChsCepZ1ZQeUN
	 H35meRQxeENa/wXMzw04h4Decm9nV/1vMRvzprimhJWTq+pE8wN5PJxJZcfLNGCQ0y
	 mOmXJbwJlKABx5lfG/+luZVURF+AIW3Pl2ozDprRtBaanJihRLGzcLSQU2A4YpYySu
	 32O/jXpwNy6IMm2KF1pfljKbzp1TtEKiqJi4XyQ4j2GWaVy/cyuvX9dE8tTb2OC9xg
	 vb0f6aC+n8c5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12A2460858;
	Tue,  1 Dec 2026 02:02:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11B87D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0419340024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1MDz-buEAKyn for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 18BE040079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qzIoIcKL
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 18BE040079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:18 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-57e468d51b1so2902180b6e.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090538; x=1796695338; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z2wMxGiItwdUPK2K5urxo65smNVSh51kzDwYcpr9IGY=;
 b=qzIoIcKLnRMW2TT7P4ch3073gF8mt1PojoZG4u0B6LjZAfGYhFN9C+zCUDcD7ROOzN
 jsnvsl+FzUYDMPZahEQbnDRb+XzfvJYMnr4MM0aQUOB1oaRhJQRe82RtkNUrSpilXXlW
 8ZCFvdklDNWIfpqAxLG9/TqQeRGZNdEeuz2pmEE7dH0+xUsw29MmEbkMuX1p2dpI/Q/v
 piw4wwf1dmiCPH6NH7wH0gFqm0NvAeqQKanB+nghZLfdfcOfn6OqLEAv62iSgu89KLB0
 PhJ00dTG6ZzX3mKEk54+iWLG2WRacB5SqYuTvSSBgdSxuiAHR5h5Ilqj+T4e9jcdjJ6A
 dRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090538; x=1796695338;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z2wMxGiItwdUPK2K5urxo65smNVSh51kzDwYcpr9IGY=;
 b=Qd9NKr8i1G3fNHVUBc7OM6r/ZWmcE7LCSKYarHSekwVyftTwy4qWoXqoHgvUUgrx1T
 /Hz8Ebg0lnmWJmhEZc4ZdTFUsRWI/qbavY6PMEtn7Imq2TPb9T4qtGQlBflGH17dziPA
 Y8EJmdFlKjj8GjI4Ecwh04p5CCqVwIeYqYIBoTO9G2bRexoImycBgKiRdXhyN1uGUOd/
 WdwxXI/oDfvXqUV2iRkOMKC5pmkpQWbEaarzkgFSQPkU26f2I/N131My3oI/w92h6wJ/
 BMYgsXnre5Ki0ZCCrsJtEYJRVEV2IrrzWmkcdlPky2UjqR8xzvYUjHmhXqtjGpeiX7r0
 CWkA==
X-Gm-Message-State: APuU4Z9vUXc+iimY7AsI/0DIIkFIRyzBWuPqX86KnbYUkcAY4qFBwLmt
 LQB4fV6ehvDjEAsPjPNUdbThPjF66VojfJvmX23cE8pHJj5fCBp81odHIAcsGQdcPpo=
X-Gm-Gg: AZFdTZfitP3tHwlqvQZ0+ancfKbizqDNm/ZSI6AdvFhnAZ30qWr0VLIoOXvQm3IxF3r
 vVpv3TI8P0xU8dmKkLM6iHdLlAqS5GNeOq2Gvg5kchLTQ9IHrO964ueANm1DoiY8NnCD+XRnDOE
 XcW2Sxcnjf9uBmHGFEY3Y1gL209iWTq3g5/5KmeDkOM3Aoh/N7Pt+OsnnO8tfPkUb92+Ps5+vKz
 HjTHNAaCbybP2HU+xwfP62umOJv3LoTgIVBfDlrUle1R7V4Rr8N/syck8w784e9t1ziuaFhMnCE
 +aTZ/Xi+Rx7HIkzNkOJpSNUbzbOLCgIXsT0ZkDGr7x/YY8/jttdE2PV3XiXC/sQHDGagvL5F016
 62Nc7iSqyexTnweR+9d87Pvk6rjcW86vuFXtjXMsk1aya4zl0CEmACOKNV+/0++qX1ZwwFfPAvr
 XOzVrSA6aDTzafNhUcfHbGTPkvN6pikAI0ta7GCTQGOMOdYM0CUKi+k4Xh5wcG4NSLbnTloxBK+
 +iMhcTcBrWpcevtbZ7AY2kw62rISjYrw+I+zIPW8W2d9Dc5cH9rWmlW0nC8MCm6LUkEED5kWNol
 9OxUgverjyBbvKw2OTYhdfyFNTfu3H0YOVMv1v98xmZY514bofyPiVgVdhVr27BND0oDVdC/fsP
 NF9TdjoD5huoVLhofZlluOhV5WhybWIfEgKWDVbjV+PzPPepD+3LyVX3FqaTFuMhtQ7EMmzM2Dt
 MhqFZ/DHfHjumCAnlXelFtUF3rb6lBbbhsajSFd5jUcQD5eIP778WI8o+YD53Lrin2FhlQ0tpQ1
 h4P
X-Received: by 2002:a05:6808:180e:b0:572:61c7:bee2 with SMTP id
 5614622812f47-57a06a1a79bmr42819853b6e.1.1796090537679; 
 Mon, 30 Nov 2026 18:02:17 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:02 -0700
Message-ID: <20261201020116.1873731-37-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pyphen: bump to version 0.19.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pyphen/python-pyphen.hash | 4 ++--
 package/python-pyphen/python-pyphen.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pyphen/python-pyphen.hash b/package/python-pyphen/python-pyphen.hash
index 3bd71aa4e9..5888c40d53 100644
--- a/package/python-pyphen/python-pyphen.hash
+++ b/package/python-pyphen/python-pyphen.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/pyphen/json
-md5  b54265294e34995fa435ec9048044d15  pyphen-0.18.1.tar.gz
-sha256  dbae6fbbe4f01cb206108b43573d857c67107be9d0e38eb1b08d6fa2210634a7  pyphen-0.18.1.tar.gz
+md5  338824701001e38c2ff608c840fc62e5  pyphen-0.19.0.tar.gz
+sha256  6b20a4f6eb676f9ead6b76cca883a158f67dd99b167b0d05afffcc8085b03d55  pyphen-0.19.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4fd1c78fcec632bc872ba7b42ba04be330029cfffa411039b48a4f2262bb8240  LICENSE
 sha256  2233a3eecf299bc271f1a9f57f0b3198343ad4ab16571d70320133002c51496b  COPYING.GPL
diff --git a/package/python-pyphen/python-pyphen.mk b/package/python-pyphen/python-pyphen.mk
index 5c4254610e..4f213c7d42 100644
--- a/package/python-pyphen/python-pyphen.mk
+++ b/package/python-pyphen/python-pyphen.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYPHEN_VERSION = 0.18.1
+PYTHON_PYPHEN_VERSION = 0.19.0
 PYTHON_PYPHEN_SOURCE = pyphen-$(PYTHON_PYPHEN_VERSION).tar.gz
-PYTHON_PYPHEN_SITE = https://files.pythonhosted.org/packages/94/47/8430452269cd28863d73b903d07d329d058cf762527ff211b3864ba61fc7
+PYTHON_PYPHEN_SITE = https://files.pythonhosted.org/packages/41/1c/0d844a2bb7f33ac2d180efe6766a5151935e458bd19a175b8301bbf65f75
 PYTHON_PYPHEN_SETUP_TYPE = flit
 PYTHON_PYPHEN_LICENSE = LGPL-2.1+, MPL-1.1, GPL-2.0+
 PYTHON_PYPHEN_LICENSE_FILES = LICENSE COPYING.GPL COPYING.LGPL COPYING.MPL
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
