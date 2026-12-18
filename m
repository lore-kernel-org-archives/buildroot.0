Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C12606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 08:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hPD2Hp68;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=N3fV2on8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2215180D1A;
	Fri, 18 Dec 2026 08:51:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a8GjxFoZOX3U; Fri, 18 Dec 2026 08:51:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D5AD80E65
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797583901;
	b=ZyR+43aDCV3SzsDHFH2TmWY4d26SMMrZuVYF4phcblGW9wx7+B+8SBHY7rMHDqyJY33m
	 dInbipIqG+NkF6yA2vx2/BgQhPAMDlh31nl4QBzIVMV0kTiku4xbQYfGnIfnaRjLWzYh4
	 PQ+1VArBLI/gvKMYG/HEdYXCp830bW76CXj6IWCNL5IlBGqB1Z1/s/7R21Q34YOX8Xayt
	 6Tv7E6bupjEFsS8P6CrzJ7Q02Rm8v2NAtpEnvYLdt2Hc8MkgKj0YKkEnbj7/EEWrCy9x4
	 Bm77k6WOvCmXZ+qZ9Sy7naPxXEz5TRoz49BCfuPbfDKf1faqP6pCBo5x1KyiEG3K6vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797583901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DtVVYjxHyp1eiD57bhp6HhgfQvjjLnkcGQQDwH5fvbA=;
	b=UGgEQH//VSHb9D0P2blzCn3CK4WqIDDQPrV7wDnrm4LDTXTKT6yaCk7c8uidux99++/f
	 gLySAHmvnabOc8p+aipa2RqEUsaVxbXRGA5qVOyWfEDzkJxE+cGorm1KyQxen+XNbYNcR
	 keC7poc8TI+lOSkVum03ioEYpodjF2LyeG7heyhHlXsLjb3Ls6ay38TI1TYGfDoIgn15I
	 SzJmfxkQkdhp0DrMB/g76Y86mDzRs9s7RhCOwWElluhbZlyq9vQk5FwendfFtkXcxMLtc
	 RXApcCSnL3s2UClr5cyw2xyMbuYjT+NV2hk7urlUl9zUNIoQCRmIlJYo+0fdSeFz8XQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797583901;
	bh=DtVVYjxHyp1eiD57bhp6HhgfQvjjLnkcGQQDwH5fvbA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=hPD2Hp68/rvJekXDArQPdOGORY0mQGphbSDhTZ0czr3QOzAfL/NBOZADMXfUkZCUw
	 vZWdCC+YB0ot9hakmVW0OntIZdbBX+foofH2FFLMb8W4eCSq7CWr/ocv6KX02Q3hYL
	 i0NKjW1cFWfo/8fUuC/6AWMgH2kV1AwyOn5KlVOa8rqKUqqVJLDc6utoaWrIVfLaHp
	 UVbyG8fhRCQh2hN3pe77n85x0eTIhobZQHgQLE7hbX9bDPoz6qLsXCkNz6QKRTroAD
	 RYi3vIcEQd7AbosQStS30Wlg5aB4yXn+pkeEFrvOgu0IWpCg11Ok+8N8GmX23DSrDW
	 wLyqjWvZ2KC9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D5AD80E65;
	Fri, 18 Dec 2026 08:51:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93660111
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 08:51:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79D8F60FA4
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 08:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eG5Dy5I67du7 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 08:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B1A160A6F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=N3fV2on8
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6B1A160A6F
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 08:51:36 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5678b92ac1so250270466b.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 00:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797583895; x=1798188695; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TnghGZXPlzw8xhRda/+y2wcRk26qN/uhgpiBKJ1qvXg=;
 b=N3fV2on8rGs216Zpd8GsXxZZXpr5lPTxQxxJ31YRMYwskQXMBk5so+t04U79hd4L7e
 JDqeU6j8CMQDz6w1PxYSAkLWLXIX2U1swb1X2IJfPisaU82xivR9lh+Wj0RU3tfixyar
 /4gki4SfuKMypRvEtMtISNdRWkcd9Le2lSmv42fYqUm1oGoWqixG85APCvh2PVezZrIp
 8+E4KS0v6rJ/iqZGsoyCLTtgQF63DFAhGnbY5J6CTld9TyWw2rrzKnhJlsLmpdkOS0jV
 SBoVor1NHU0pNGnrxSLY2Jobr8+7I6tu7r/7XM8tScmBVGTLW9QyfGgO4e4HcSpQc7XD
 78Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797583895; x=1798188695;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TnghGZXPlzw8xhRda/+y2wcRk26qN/uhgpiBKJ1qvXg=;
 b=dOmVFCBiAASqt8zArK9A2j7PqraBR493kTKQ75UMkRJgYsJax6GFnwyGp7i/CeIqWR
 g03AJJFdNUIji45HUADIu+Z8OaDLzPOSYzFrmeEO3HvrFfm167YIW9nKjvblSrgt+hW7
 4f4V2kXNU9DnaL/bTfPyS+5TazPcw0cWhAiBlPDdnjshFoAVmYH/giuegkqzEdRNDC9K
 UTGIYLp5clUGcBcD8qSRGv00vtmudcOik/ABKjl07GxTEE53+Av8bD7LuBHmxo7MdAsn
 tw61A9NfkKg7rnYj76BbQhWFPLmKUaYkKaXU5ZeViOGxtN0XOYmVxfNCn8F1o/XwfH/h
 /7Pw==
X-Gm-Message-State: AB4q+uHWa0GdPPwOjJ/SLl5LW1WJFb85F4ot/jjr8vcfx5xT8B8Txo3b
 zpvPNLIoFXiz9xLAMcqqhlSliyaNxA2ojJM+cIdH604+/NTMkroYosrwuKp6mA==
X-Gm-Gg: AZFdTZeD1H2NPwFyaigNlqnEE02d46yjuG97lo/WgL8occpTIrX5S60kJtPXLAcQBgp
 JFmd5/+8VPL3S3bAHgsuuZLCUUpWcPCjsVpybwjPJ/T9oozJ+/bRB3VAOw9HzeKKGUAo3GIztjz
 0nvoDIYEClMD7BIivxyCcwZorhnGJ8dsAypNRcp21PfGACiNaVBw+gCNi494MDb4MSs5oPPC2O7
 i9spUSyrxOPcEp1h1xjWpeAiF0/29btJyJpAJMOagVBtCigQlltRGZb3YJ4cjU7PyWjMWW7Vcbl
 4vKsvj63BvOXpsZQkThup9/lKzb+KTPiRK01NqF15WI03bPNNA9u+baevrfaUy/U4WPtT7D9h9q
 r0xHBpGCVtGCA/n/09e1U0OlCSSXEdOff2I2iUFNMjk42LdQBhb5M3sd6sqZm1Y/zVGAk/WlrDf
 gVFTLcGbkqLPzeuTAmyLvsT1dv2+pmVcJIWVJUGOibI5JgA2oL7+D2TUhKi6nrZ79PtHbcfWaFU
 VNYWHuAOMotdi+Xk8I00yw1ZGdTwP5lCVqKUtYkcM9CPtxxqPQidlQLV3er+cEupXHyPa5c8hLA
 q0rkVj+WugVku0tj6N2ipXGGA/YvvYXGvhxj6ncgcAbQmd6CrJ1Vo0iCkZvoYILaDdcS+arMpKy
 ItX+oGJjiHZ1b3Do/espdBaNmKo2sAA==
X-Received: by 2002:a17:907:da5:b0:c59:8939:43e4 with SMTP id
 a640c23a62f3a-c59893945dfmr16417466b.19.1797583894808; 
 Fri, 18 Dec 2026 00:51:34 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cae328sm247827366b.11.2026.12.18.00.51.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 00:51:34 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 09:51:33 +0100
Message-Id: <20261218085133.1995587-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-automat: fix setup type
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Bernd Kuhls <bernd@kuhls.net>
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

automat is built with setuptools: its pyproject.toml sets
build-backend = "setuptools.build_meta" and requires setuptools and
setuptools-scm. Upstream commit 643f7ce4ff0d ("allow 'hatch version' to
work") only added hatch-vcs and a [tool.hatch] section so that the
"hatch version" command works, it didn't switch the build backend.

So switch the setup type back to setuptools, and add the missing
dependency on host-python-setuptools-scm. host-python-hatch-vcs is
kept, as hatch-vcs is still listed in the build requirements.

This has been wrong since commit 884626ede203 ("package/python-automat:
bump version to 25.4.16"), which switched the setup type to hatch. It
went unnoticed because host-python-hatch-vcs pulls in
host-python-setuptools-scm, which in turn pulls in
host-python-setuptools. It therefore affects 2025.11 and later.

Fixes: 884626ede203c6a055fbbdab0cc0219fc5ae2cbf ("package/python-automat: bump version to 25.4.16")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/python-automat/python-automat.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-automat/python-automat.mk b/package/python-automat/python-automat.mk
index 807846b4af..dacfc205ce 100644
--- a/package/python-automat/python-automat.mk
+++ b/package/python-automat/python-automat.mk
@@ -7,9 +7,9 @@
 PYTHON_AUTOMAT_VERSION = 25.4.16
 PYTHON_AUTOMAT_SOURCE = automat-$(PYTHON_AUTOMAT_VERSION).tar.gz
 PYTHON_AUTOMAT_SITE = https://files.pythonhosted.org/packages/e3/0f/d40bbe294bbf004d436a8bcbcfaadca8b5140d39ad0ad3d73d1a8ba15f14
-PYTHON_AUTOMAT_SETUP_TYPE = hatch
+PYTHON_AUTOMAT_SETUP_TYPE = setuptools
 PYTHON_AUTOMAT_LICENSE = MIT
 PYTHON_AUTOMAT_LICENSE_FILES = LICENSE
-PYTHON_AUTOMAT_DEPENDENCIES = host-python-hatch-vcs
+PYTHON_AUTOMAT_DEPENDENCIES = host-python-hatch-vcs host-python-setuptools-scm
 
 $(eval $(python-package))
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
