Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC844606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nONdbSFp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vrej0I3N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8083360819;
	Tue,  1 Dec 2026 02:01:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R0st6XO5uR8X; Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E2A660832
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090501;
	b=DpagWOrH8inksoCLD1MBP60yaAzsiiaPrATj+W/nJbkpld6tpJ7RiWcTZ/OXZbjiILlj
	 pV7XYmRy9QZVbx8hLk6Ipsgjdofsc+OgS35nG66lBXwYisRGcYGQqUF47FiHS9mUNC2DS
	 Hwrvc63E+zC3Ah8FJp57fzLEpzjmrXfEfSo5frQSjD3uT5B5MrF9Cee0J949vJ/vDknmf
	 umdJxxDfioIXtaE6OOBx1b4koyvDAM04EJ3Cc52u2JbrNAaZneGDq4xCxgufIZsefsixC
	 ij/Mey24P/rH+z6hvCONb0KXdNmD4NBjNtUOdDgRMeaL+n65n+nN0/C+OP93l2r0kdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090501;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=j/E0xwNUGDROz4HtLu5HLsMz1mSV+yU6nHl62iCy0Fs=;
	b=K/e15dB9QCxqiJW7WXoATQUWWZAv97rKYgIDjqgrvc+uvtigBMRYotvUSfKSS8mrCBZa
	 +uN7qHsQ85UqZYAcjJWIo/6CNU4LW4RvetFEqvdKrQ/jgyHWOnmLQXxHLY7w7fc/1cDQs
	 uOAWhCtFPkeM/6ItrxNr6jPCyh5JAYcSdnqB15v481UfhmffYN/MXnXWShBY3NdMryTqF
	 7YVgdt6kcBo5KqGf0TM6gfsRnvxxLmqcn2fTGjJWCa6XUTd/Zw6Nct8Uj7Ci9k+hyzJZp
	 F8mLdHoAlegj3t60r2YnEVO4iE5DDJzQxxg6o/GGWhjTZm2L16erk/jQTCMNkAca3bg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090501;
	bh=j/E0xwNUGDROz4HtLu5HLsMz1mSV+yU6nHl62iCy0Fs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=nONdbSFpKEd35WICHX4nXS9XDUKKYF7e9hHLV0lQ2MV2FLS6JthvWv2nd+p3Mvm22
	 bTajXr6JcI2JalsinCuBV5uls4a4f82f+eN+ecEy1H0Nz0ddE3PX1MgluK2VEAMM53
	 Qy10a5JJTBz01gboTIDKP/Vs8r0pm3Hn7OXPgJQ/EgV/7vZic6XBSBw2KcZq9x8c+V
	 Nluh2KyPI2PhJzObFtKpyFfEY70OvJ89kM4VJN+nejSd3gfIZPBhcIH1MWo3Wnw0sl
	 foLevT2ZzWs4Fh4BORTYh45Cf1KfgKpX39evTTyukI4OuM7vA8ItXQ0jPDp+2AQ3CN
	 ucrFokRoavkIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E2A660832;
	Tue,  1 Dec 2026 02:01:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D0F7325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5379740079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pCX-UredFE0n for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 78CD440024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Vrej0I3N
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 78CD440024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:37 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71af0656bedso6879638eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090496; x=1796695296; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zok+stWqcIgYTdFXv8wm2sQZXI/fUgnnlF4+GjrJ44A=;
 b=Vrej0I3Ne3g67I6jLtqPLbee6O1+Ccuc0LhL6FQZknp+/+kWv7srCnj+28sGQTFx+n
 ow1uenPkjlyRzCLQMPL5K/MqaXrcBHqkLKz/gzFE43WTFggzV2B5sFJ8zU1cr9XFAC51
 5e1luIHAbHix9reXHnERMwoEZ4g/vFS+lNeN23d2AYwi6dnJBDGvQFCgARtvk5vHTkqb
 JKjYztIF+CTy1uJVAxUuKTe/M7pLCSudwG3/rurtN4v4pdQFHK2z4KKc48sKLzUgqrOn
 Lfncr6rHg6fPbpJvY94nPtFxYTPZyfu+Pxbxwsjr7jcrs+bSMq2QovPGt5r2TCqR9hdi
 f/ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090496; x=1796695296;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zok+stWqcIgYTdFXv8wm2sQZXI/fUgnnlF4+GjrJ44A=;
 b=WjQ4k9QqSf5IYVCwvwNw3keA2HFIuZcy1F1k0dGuuZLcdTdW48onVcyAW8FUOs33+z
 Wpyod6Ryz5qs+wzyBUILjAM6AVQaco7RNmnfTe/PoIxSuQRexEeWtYkLOnhsF3oHCiRS
 2UR7oE33wseOiGlAHkNwUmPcaj9bJMrmoUaUE0+l1YDnZTaz7C7HnmFOLKcwI5gKQQIq
 F56SWdyvRjg4yzmwQ6reGuRHjfItSGR2MAZ7dBVLJslBo8W7q2CgyB3XO7frZSE5/Wp5
 eg1iP0xEP9HtQzHQ95e9rvsed0CMM/u7UIFacLg5LKNuQMXtfqEHAcjIfPlglbmf1rLL
 OhUg==
X-Gm-Message-State: APuU4Z+A+NehIAFZRVWKxiYYXHKDpBoYFpwynXkGuA4aacQjNiyuxbVT
 grmplYMmob9hUAkDdGqU+Bjt+/tluDClsPdRWhh3hPMHIrpTFgXFevmnjz6UFUJ0
X-Gm-Gg: AZFdTZeMDf/oxybbZFFk/yy6PagqW/JCH/VFwxYTBvrR/I5tRC5DxhPYoZurZjGBqYE
 Io42T24IlCkCdNafeFSfRgK0WIoOPVO5VlQACjMKGxkNsBHNEtBzw2LT37VQB2QnC7vM3eUwHyw
 iUiKCetGEiUNfGVMGFqpf4xx3HFwNP/X5n2GbLnA+MuhpOwCXEGrqj6s8rwxCbRgbQKmzB2bEbY
 P7h1sQMTFM+5xFXHqdEfdO92uYNC4VhhsI7paZaaHDQoALJ9jN6cph2YUnKJ+b1sEPACmoEfzJb
 Q7StrW13/t7y3a09gfo3HcUCGpkgGx7C1G3MgF96v8QdQAZBCXQVsyPtm5wxVGBKH4duv9ZpZXY
 CJ+q9lg5MnxxDto0CPB2KrSrXpz3or24SK1zmBikZSASFa43tEz4qGyFg5KmM3tvx15up0/g4Sk
 1PaLD1ncbGVV2xzvFlZw61baTUj3T9zk+I70QA6cVtGktznXUe/M6eza0UIWVrf2DpgzFK/LrBl
 IUjS0pZyKz5pY6+Ms+MrS5sfHR4MZpeb4b7+7V6MeBfMWIs/zhCFP6M5ZL0DeVvJ6ll5PpqNRDb
 cVSoEli5a/d+RpQXCVcIfMrbP5/a5zw/5Qe/sr2/jFBlzcM01TYJ8tQ8euzM+MdBI/Mv631p7eN
 sTx2oh7zuRmf7udm5NZmaFM3+KnyUd+HKxa3NwHtyymuc31ZGaO9MK5GXYO0ifqGsgskIx5gSix
 P7HGHFrYO+rgjR/h9NpaITRM07tTormpzGzH47IyhwZqSyOJntlmMMqRWADszxEo7sr6uKxPN+8
 PU+
X-Received: by 2002:a05:6820:83c5:10b0:6f8:2346:cd8e with SMTP id
 006d021491bc7-71b395b82d5mr20631776eaf.80.1796090496149; 
 Mon, 30 Nov 2026 18:01:36 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:37 -0700
Message-ID: <20261201020116.1873731-12-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-certifi: bump to version
 2026.11.20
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-certifi/python-certifi.hash | 4 ++--
 package/python-certifi/python-certifi.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-certifi/python-certifi.hash b/package/python-certifi/python-certifi.hash
index 96b977a4e4..6c301d3d80 100644
--- a/package/python-certifi/python-certifi.hash
+++ b/package/python-certifi/python-certifi.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/certifi/json
-md5  9380cf82be7f2a74885ca68665b4b12b  certifi-2026.10.23.tar.gz
-sha256  a9895e6e2758b371e0545e321a3a8fd1fcfd9829ada8824a936dfb16aaaf36cd  certifi-2026.10.23.tar.gz
+md5  f8584dca42f53348e4e763529394f818  certifi-2026.11.20.tar.gz
+sha256  af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e  certifi-2026.11.20.tar.gz
 # Locally computed sha256 checksums
 sha256  e93716da6b9c0d5a4a1df60fe695b370f0695603d21f6f83f053e42cfc10caf7  LICENSE
diff --git a/package/python-certifi/python-certifi.mk b/package/python-certifi/python-certifi.mk
index 38fa5c8f22..d645f6ec00 100644
--- a/package/python-certifi/python-certifi.mk
+++ b/package/python-certifi/python-certifi.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CERTIFI_VERSION = 2026.10.23
+PYTHON_CERTIFI_VERSION = 2026.11.20
 PYTHON_CERTIFI_SOURCE = certifi-$(PYTHON_CERTIFI_VERSION).tar.gz
-PYTHON_CERTIFI_SITE = https://files.pythonhosted.org/packages/fd/11/b524cbd9bbdaca58608e4cf4053fd463417549e1959fa8d3aa18319f9555
+PYTHON_CERTIFI_SITE = https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51
 PYTHON_CERTIFI_SETUP_TYPE = setuptools
 PYTHON_CERTIFI_LICENSE = ISC (Python code), MPL-2.0 (cacert.pem)
 PYTHON_CERTIFI_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
