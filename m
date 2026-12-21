Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15164606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 20:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NRxFpY9R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emR8oncl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2906D606DC;
	Mon, 21 Dec 2026 20:29:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y3k8FcLslmtg; Mon, 21 Dec 2026 20:29:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9883160603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797884945;
	b=o+ClX0lsfJhr334JXIFYEFuZeYpyzGedHTWIRHyb5v5oUMTnrF674WKxa4CDewhS4PxH
	 IGNROgzrd432G9gj8izzOHSozRI8G/U8ztsM2u4ecIiQ4Fzaecs3eqd3zBIZ3/f/kl2ei
	 zhOCKSDyO4vYy8QtwhuSNTqXSaiXzDab+BVXf1R3DTXLJTgyhklwLPa1VxmUQ1XDEDnmo
	 /0+sYLXMML6ck7oXXh0kRtRWn2bjVl00CRGpKye/gCPqUF76eP/MpL+Qh1YOl5gpCJiSZ
	 QvyRj20F9HA0R/+XgockLsTMC4N9R/aA9Vbly26Aa+24A1KZGOR0rrtQa/DIlHOjonA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797884945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nzqQPy90y3R5WaAic/6ISQnxbYRmVIoBwmfSJXG7MKo=;
	b=DLcxEs6T7V2Q4Anwao2RpHEzdYP4RaOZPudHkZ+EwY+r3uRsxhhN/GPhxxbzCQ1jDI+A
	 wtRg83UKSRMwrRajZrwsSKKZgdhCFGqnQOnXFpWOTaMTquflqqUMFqVgXSDNP+8MK6j9E
	 P3m7B8Z31HKslNEA16vPTgfHE7dGWeqzHF4HwVhsROBqG33Qh4tV6pJ104eK+4lPhwf22
	 ajdHv9ZIF+q3k87TPylOZVK4wpI5noxjKOmEpbkWHInfr2D+FQ7w9wf+3JBr/C4FEY2nH
	 w1EuoQ83AButaxWnDXRbmkUOlwFp9wcQietZ6wO8gFlXRbMsacuw4vKTxpSX9tAxKVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797884945;
	bh=nzqQPy90y3R5WaAic/6ISQnxbYRmVIoBwmfSJXG7MKo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=NRxFpY9Rxci1JoemC5sgA0HA7KgHwByv4rasZfLJOus/PGUMOat2oiuQ64Wq7U8at
	 52Yzn/f384WmDUf3k+xNTOisbKjtRrlR5DtqtdMV5g5H1ve027hbs9YtEmsStARbuz
	 +BuBNbChcy1VEWZl/rCNduHw9YvmNL1nR+qU0j3A7kDavz+U7UdN3Pgd73TJuxowkf
	 TpUB8i6P/7fTfi0tmhR3+bsIy5hOVQrLxmQV77S2Fdj75a+2KyobYMWp64/UNd1YkT
	 XAN11C3KyFYjbFWlN2DiB20cXls+iszCwXjAr94K+8T7QLQoOjRaED/S995aPpDKS9
	 AslzWZnvhDSCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9883160603;
	Mon, 21 Dec 2026 20:29:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 141D26C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:29:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05A64401C1
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:29:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lxMnR6NLqZ_J for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 20:29:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5134E40173
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=ckhardin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=emR8oncl
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5134E40173
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:29:02 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4f4095a7aso1280537b3.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 12:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797884942; x=1798489742; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=u1N2oPXQ0CRUK5yjIputfd4rtCJS7dzjg2mLLKt8FEs=;
 b=emR8onclIvJW/BhuXsESO/niQf8aiND17DKMQZ6ui4gIRfWuOhR8gTGeSNeZlxIQzN
 SMqdarJ3sZfKjcRZfntdqiq8mMgdwBijgDlMfRWkPYMGSK3QzL8iR/eQredSOrnKvPRD
 QF1so1fziG3UoQMuUck+glMc8hiyu56oysIGu5gQa0cN6nhgq3KTjBZyOvwwOPXp7x+7
 2qzAkyRUQF9zR0Py4ZavR92RfSzZ7FObNQ1vJ6fwPXv1K94UJR9kQcBMhMaryWcWCMgv
 laJgIi09VfUsnJqXCyqgEWWAyo5T7h0rMLyBcRrwKwcASLgTJvUPwqOs8+ZWlQ0oixpE
 PSHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797884942; x=1798489742;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u1N2oPXQ0CRUK5yjIputfd4rtCJS7dzjg2mLLKt8FEs=;
 b=MExKlT9HpBYS0rqG2izO0/jI4BcP7HPQ1lV8oOZ2ImXryNs9rfMHhXo9p8ntkoHR0k
 ZmZyAcytFZoXKuzzWVNjZbgMfkR2k5WMFuXlzufr424GOiChvdKfQjHlFwuOmLkZt0bO
 2Mb5h+qlt1uFInDrDC8MzHwwPPg+gqWzTpnfD9BwRGCHil1qchoAg4TjcbKNDX6V8zPl
 AeguJN+xs9DBHUiCb3HVUurx4wB3fpFg3smpS6S3nrnadG6vHe2p3g+yjV7cAOvGkVmI
 XiZEN+x4Qra4xuv692Uf1+P+B7lt/xNyBS2Na35JnmmA2ml6TBQgWZn0Dj9N47QFPlwk
 oNGA==
X-Gm-Message-State: AB4q+uFKSk7Di/l7tCikEkZxUOjzxyJb1/m6k0YZZxG56kYIasnkAhAn
 zDJttzCQbLvm6xX6yN3JYjHttx9cShL/Eq/eKBsyN2CdWrM9wSbqCeIPi1R/dg==
X-Gm-Gg: AZFdTZdMlx1bKrcoFJrCjjuH8gf+xiQ6gbaei4+TRsz7oIWnSWCsQTc6Z3oAVrkB9Q1
 +SRd8kblKY1MUyK+Oko+N6i3llwsRc6F5g8OO4syst+0MxVa3aVqGTJpilnKVk6etC3O7hfrP77
 6e5XApyg5Wln4vYXne+yeYfNgweVmNoXhmMZESD0e85DDKPAEuLp385OsoSr6kFbb+fsqH3tCF5
 +Is781c5MFZXYHiJlZC66YDUWJ57DCCfa5c7VLoRpdQX4nAcdR6A30av2UTTuycUPcwjxZmq04s
 vZP9EZ71Hr8ok0dZ5s//yRHrp58MsywwsBpBUrXBYt3tCrwvotW1lR4LmUur4dP+OIv6AWZVRxx
 3IBEjdGoKjXNfto69mtS5yt/uQOgq/OlzerOAZmzjC62b6wTFGJWIjz4eCW1QryPnEYKHMMsVWW
 dyUukX6Xzrwd3BIWL3a3oo9ndzvVrJAbYqN6LS9yW5v6Xe0I3I0Ba9ESWs36hMG7rrPY+8kUP2N
 vCVbxVoKBtQa/AOPgu6S+IsIo3DN7HYKxIp5VMoeUqvmCmw1L/LMTy3P8DoGNnLS2ytQMRU51je
 QrL3OJOmZyMBZfftTssyOa3IEdhpMYVpujeNL9iCzm6y2rnODtyRa8rcBNPAaGqo6kAtRo8q/Yd
 O9rZ84N999jEJRAYp9qSSIq2KdexgR+xaAiUgbKWpdi8=
X-Received: by 2002:a05:690e:1909:b0:682:45f:6de3 with SMTP id
 956f58d0204a3-682045f71dcmr835215d50.3.1797884942032; 
 Mon, 21 Dec 2026 12:29:02 -0800 (PST)
Received: from abyss.attlocal.net
 (108-193-1-150.lightspeed.sntcca.sbcglobal.net. [108.193.1.150])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d91aeaa6sm3202067d50.0.2026.12.21.12.29.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 21 Dec 2026 12:29:01 -0800 (PST)
From: Charles Hardin <ckhardin@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 12:28:55 -0800
Message-ID: <20261221202855.2427-1-ckhardin@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/python3: use libedit if it is
 available instead of adding readline
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Charles Hardin <ckhardin@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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

Similar to other packages, use libedit if it is already selected for the
configuration instead of adding in the readline package. Because python3
already allow libedit to be used for the python3-readline module this is
just a simple configuration and build rule update.

There should be no external functional change expected.

Signed-off-by: Charles Hardin <ckhardin@gmail.com>
---
 package/python3/Config.in  | 2 +-
 package/python3/python3.mk | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/package/python3/Config.in b/package/python3/Config.in
index c362c52ab3..6ba09350e2 100644
--- a/package/python3/Config.in
+++ b/package/python3/Config.in
@@ -73,7 +73,7 @@ config BR2_PACKAGE_PYTHON3_DECIMAL
 
 config BR2_PACKAGE_PYTHON3_READLINE
 	bool "readline"
-	select BR2_PACKAGE_READLINE
+	select BR2_PACKAGE_READLINE if !BR2_PACKAGE_LIBEDIT
 	help
 	  readline module for Python3 (required for command-line
 	  editing in the Python shell).
diff --git a/package/python3/python3.mk b/package/python3/python3.mk
index 350db65289..9298975b37 100644
--- a/package/python3/python3.mk
+++ b/package/python3/python3.mk
@@ -83,8 +83,13 @@ PYTHON3_CONF_ENV += py_cv_module__dbm=n/a
 endif
 
 ifeq ($(BR2_PACKAGE_PYTHON3_READLINE),y)
+ifeq ($(BR2_PACKAGE_LIBEDIT)
+PYTHON3_CONF_OPTS += --with-readline=editline
+PYTHON3_DEPENDENCIES += libedit
+else
 PYTHON3_CONF_OPTS += --with-readline
 PYTHON3_DEPENDENCIES += readline
+endif
 else
 PYTHON3_CONF_OPTS += --without-readline
 endif
-- 
2.54.0 (Apple Git-157)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
