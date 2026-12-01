Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5CF606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jA8/JOSH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfeeOKFi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0E1080F37;
	Tue,  1 Dec 2026 02:02:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E9azxvLrXmPD; Tue,  1 Dec 2026 02:02:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2E1BA80F83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090543;
	b=mgqg7NUiLS4H8XdBnOiY/SPnYpJygiF5LmL9SLb5TNlKJz+CNVaJmk2iAC477si9BZ0Q
	 ZF1DG+UQKFUCjxpbto6DNByG5V029CrzyMBfyrbaQceUH+UiInRrMSZFlzChBiaF2PKGB
	 a2/PTvUn2GMfAF7C3H+IzfSVUNpn1E9J+uvX9aFYMHUoo9N+MGSx9IZkUgltYWtGKnwPD
	 C0lARurZFXentd1LTBNvyDpWglEMU+ptsAd96D2NVVCg8sSGVax/1Uex4KvmnubDSxsn1
	 MP/dYnynTUzzBFQfyZ1bfdqS7NLig040hlgV2Y3ALzcFsF97L88E6x82v6hxolKyStA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090543;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vJfJiHuWbQhbfNBOO8z9ivp4Ej0sDc+3MXAswez0C9A=;
	b=WwLPygFR9hIZk7/MsJFO5UFi/X0EjfVnEB6FmqlzrfN6zkHviyPFNuoQuQJXvf6+oCnH
	 iUjt6yx7cHcKvpldwNOI5lp0vQFcaL2tIAgY5J3dYWEqrmyg+CLtunmVRU8zh7AKMLuGX
	 sQQUoPVzZmKlHnm5gwdVTfoJqdSahD5+PylgEKHwjmk9hnwvPfhGhyvtVy/78YuYG7/IE
	 ziHl4Bqza7NXs43rP1cywlJuf6z2KFZa2pgyLlQjvk23C+UbttnwrJ6SlV3EpM1h9bhy6
	 Yv1O5FRy+29bDwsxkM65SE08rs/TP6C0CEO9Hq/sFNjkVcLgka1HvyrRtYTu+K+x6JQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090543;
	bh=vJfJiHuWbQhbfNBOO8z9ivp4Ej0sDc+3MXAswez0C9A=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=jA8/JOSH8gc1Q/6oUp5O8uCBWyQxHx9OU/GkdFwEbgWzuMEaw72CtDrCFfUONquD6
	 SUl7/Ao/FG0Hd3jCEBtzff7sbGT89EVmKYGL6jh4LS4ugl9dFebl7V6x+/boU/i3ak
	 vO9bttS3ONmzMK2dzzY1zirZIg+521+bkPByVduN1UjMsA6uTQMa6PoYcUQstA7Wku
	 voCVLn7QmUqjiCym28TDuYMJLgxoNalV/BfTCWBEnDvaCLhTOvrowBkcVoDQGCkYZN
	 63fJwR74zTx1lgNk+M8X/liVHdGwvI8YjYQvXIOuH8tzCtnPmLsef2M4M71YxhBXHa
	 hhzrJadhAQFgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E1BA80F83;
	Tue,  1 Dec 2026 02:02:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 360C7325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2809F40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aiKP4lqkIko7 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5AE6340122
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HfeeOKFi
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5AE6340122
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:14 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-70059e4dab6so6005182eaf.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090534; x=1796695334; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/eUkQREbgm+PM3AIuhYFLEM3wHnRKwYs+8o5mXj07Ro=;
 b=HfeeOKFiE5gMWlQ1/SE1YHwhPkAzEFOf+UaATpxyPSgggOcVAyOUhEC62fig+eI6NL
 SnxhUC6IPmloeXD10dNn8RC8OqALqq+ewiKtY9OJpmK6WuNP1yRLccZR61wke70C6qgQ
 ePzGoXRQgSQSBSkVlZM01IWtwLtm+sp+ZYz2lLHndfcVFlh8VgSxTmEHB+PycPYEVtjm
 FL/8FifXMgUctKtlD8gLEuzPB2s0I1aZUvlAu4Qa0MAyyprPOifAm/JalJu08ZpkHyTD
 XrMjsjMH6suDTY5B+PpT7gpmb9iLu7ea1pnpYlU9X0qZm1IqdkJEsVUfbCmSgvmRxbt/
 bzxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090534; x=1796695334;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/eUkQREbgm+PM3AIuhYFLEM3wHnRKwYs+8o5mXj07Ro=;
 b=0NiUFX3z301ZfcX+zO/LdM/MfKfRg/hEF8i7WmzzA+mXaxxAjT7l31feKsfVxWz1eO
 ZFxXAIZbkVdNe76o5jGpqH7TYvuVXPogJufXacdI4zSNWmaMROBo0sPm8/I9qFthaC03
 boKJjLsJy7LsontHbJQnxKfeareqVnzAtQm0ZO+AGNNAdgm8wVkV82TFp5++rejlOGYw
 iGDgb7ugrJ4y7i9/csOMZ7z6KtYri0HFXqGbilJ9ATqp++qfNCdg4LWlc5dHO5L8/3Bi
 fm8K9lrhdhcitkwfuqxVPfedJTncDsNgiSjjXdBWnrt7ylkGRkiIpYDMKBdYjgSmOVZp
 D3fg==
X-Gm-Message-State: APuU4Z+M1ZpqC/ue6pFg1hY5oQB2uQLclaV5eL6vNNMhnP2bOX1OLlqL
 pLMZ+e+LUREFeQj5SOQ1ismzgbUW655d43ZuZe24V6e5Nxbd+7vzK89nBQ4PXF/C0J4=
X-Gm-Gg: AZFdTZcKHkR3V8Qduc0JSdqmlls3+6VNVyTU48o3LXA4/BRPUKiRjg0GeciBE9vFHVn
 gMALWWV6w8A0IU8/+ocBJPG9m+uEGBO+X8EXBQu3TQAvyk+NddyAUJzRc0/gJF1nYHnkZrqRAr/
 +td7Ftdk2Tgr5oGzbQE++w5iyahDBeqUZlXosTe7TuDTTWuZUxTDhMzmDbqPYDGUKdlRsWpqUG5
 GXszxH+10VBb/bncz35v4TEfmViD+tkW+a+RtJite5Vx2TPzn3514qlB3aFUnrgBIsQbZ5qa32i
 DLwJDObTnmJimyJoBfScoEylrdVuSYTeueONQVxf+uriFcC9uGz1OQTPwGcJ5wI8ubuWQzqJARx
 J8OlZTuxxSTxAzTHBPOmQty42iOevmS2Ae6ldC5lJgPksCIwb8sjRZrmXcgFDyMm7Sd6g9PIaOR
 SJy4uvbTU9Upc5CXMNaKbJCjAPtrHvHQTCNG6XDzM919wiMPuzRUX4RE6sW/iNU33Z0NLCDb14o
 kJS5q8yRYHnmfBJpDU39IMx7Bawr7Cpm6Tpc0FsCQO/Qotw8mOumZ7EcY7dpy/D+7/4QruimA6e
 uHCqiYxHVo6+naswoqbRkUGZjLeNX6H0Zv8F8u5VxZOuUIvP+SrMJfQJa7kwzcWgHcmNn/rMp3G
 lxXo3CKoIhIPWSL7KnuTs08maOtUTZq3ey3F+1n/p1y8VugJHTvU3tSX7WMgernshr6denj/FjG
 00Tjmfjwvp/oIRgDPVZm42WYGFmlWFcvo2Uhh0c2B4cOqKvKcVcFrdrBuvMJRzq+kFQwKDu8QkH
 eEGvg==
X-Received: by 2002:a05:6820:1c81:b0:71b:7f39:9a2f with SMTP id
 006d021491bc7-71b7f39ab2bmr17391714eaf.63.1796090534020; 
 Mon, 30 Nov 2026 18:02:14 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:00 -0700
Message-ID: <20261201020116.1873731-35-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-psygnal: bump to version 0.17.0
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
 package/python-psygnal/python-psygnal.hash | 4 ++--
 package/python-psygnal/python-psygnal.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-psygnal/python-psygnal.hash b/package/python-psygnal/python-psygnal.hash
index 6238dd5b4b..e497623b62 100644
--- a/package/python-psygnal/python-psygnal.hash
+++ b/package/python-psygnal/python-psygnal.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/psygnal/json
-md5  3d91dd25a636441ee2aa6d8b703582cb  psygnal-0.16.1.tar.gz
-sha256  8e30df5e8f2a927191afacd22653924ba5ec54ca00f965f4af3ed38e37b727a9  psygnal-0.16.1.tar.gz
+md5  beb12b51cfb3807ee257c51f5cb7e687  psygnal-0.17.0.tar.gz
+sha256  6fc6d071724cf4ca8a35f1f0d0c3c953518bcb0253ccb4fcc5ea54faf4aabfad  psygnal-0.17.0.tar.gz
 # Locally computed sha256 checksums
 sha256  50169b145e35e6ae11a1e05cebdaa7052a58a8a2325dd5c394f8a68199c78415  LICENSE
diff --git a/package/python-psygnal/python-psygnal.mk b/package/python-psygnal/python-psygnal.mk
index 74c3918e84..09287fcfce 100644
--- a/package/python-psygnal/python-psygnal.mk
+++ b/package/python-psygnal/python-psygnal.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PSYGNAL_VERSION = 0.16.1
+PYTHON_PSYGNAL_VERSION = 0.17.0
 PYTHON_PSYGNAL_SOURCE = psygnal-$(PYTHON_PSYGNAL_VERSION).tar.gz
-PYTHON_PSYGNAL_SITE = https://files.pythonhosted.org/packages/75/df/2a94607af05d91638646339acfc02d7c865821c21356ddcfef3d6b4c7fb6
+PYTHON_PSYGNAL_SITE = https://files.pythonhosted.org/packages/15/db/28806ea82cd8a3da0d3529b86b3aeefccd961cc2a5d022fb38bc051c13cd
 PYTHON_PSYGNAL_SETUP_TYPE = hatch
 PYTHON_PSYGNAL_LICENSE = BSD-3-Clause
 PYTHON_PSYGNAL_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
