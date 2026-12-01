Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B69606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sNSWxrvU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhm90nkR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EF1E6080E;
	Tue,  1 Dec 2026 02:01:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WfZWnS3dP2AA; Tue,  1 Dec 2026 02:01:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4ABB86081F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090496;
	b=bro01j85G/FJvcbBjhWXIihPQ9cyO8MnfeseJlW/dMl70orcmf7G82dnX3vY602MWUj/
	 8vBlbU5vylB/bqP3N0LIW1CQ5kGbdlewy9qslM/JaBFndm+l/YfjYG1I01CeTZr3i1cgo
	 X+aUOmv8vKiwlrfZxbt4vGDoiwjOhlw/5qIK9Qi6d/oJ26t/ogdP/91na/w8uZhk7TGa8
	 aP7N6Adx3720c+mtheTR8FRgM0pRPA6ELnx6TpIPPIPFH8Jndn7C2iCqJnDqjBBUEJsDg
	 CNOONqOP3A5jJXI+/IQbMnUqrG36/WUk/SVkbLL6/YNKWUhE/P8W9Ox+qqPqIeWNSLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3ihj0jMYXUY+NVPn9HSLjhDfw5HlIJwT9sra2GEVmPI=;
	b=VZxfqbbj5F/wipQnpHAIcJzlcFzSK/b1NK2Sza+7/1rrVh8a7U6YMTHZPUObkhyROsQr
	 YmMdLem6W1rZdzv1n33iQMbaEwm+c1Opxo+QAcL0JDJZQoNd6J1MOlY6iEIdAvDzfowmx
	 8XnhwI349Mn8W8dAS0UdQGk4nOMJhhxeqHG53FqLhxF6Zs7dNy/6VnH4hvxpHxGU16hOI
	 OLg604oCWhkcXHP0S2tj1GljmzzkKVj8wvybJk6TFhZntJrF34LF8faD4NePrIIgDD1ya
	 pUn/WNDa3VKbSEyQQTiab3/gxzP5do0AahrfzssAe+a4nIkHrK17bsP0LmUgZCBVjfw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhm90nkR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090496;
	bh=3ihj0jMYXUY+NVPn9HSLjhDfw5HlIJwT9sra2GEVmPI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=sNSWxrvU4l+tZlsqxVL2neYQ63+9NrOQXV0/SxML3p6OJsp7TFKbtg+P9k6EmS66V
	 YvRepnMbk++uV+M93i7EvJktQ8N7jLVlwNkBCN6sIO1HIT8nL/4vYljNALMf5hccvj
	 uscZ8eWkUYctW9GotqFjC4Vx+IimBY41Nmv9SfNQABjJ04FG6QhRrJwvXpMddDfCgE
	 BhQMYixgQk11oolqpv61I2G4Od9kQMjkR1RQYPOyNNF9VfB+bUWckwITkXcVIBhnlM
	 ut/fQobXs1vAyjJfvLSQP2oaXmD8MB71PfgJKFR2Ye+Y/IsvPkg5v1l4q5idwSSAOg
	 tPkOYConZ4BfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4ABB86081F;
	Tue,  1 Dec 2026 02:01:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C552CD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B1C4D60838
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jOE2vMcuSAOe for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 63FCD6082E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dhm90nkR
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 63FCD6082E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:32 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-43bf9548df4so10619862fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090491; x=1796695291; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HBgZw44Q8kkKZiaKqcnCF9RdjYsl4q6b9WLOwB8tiWQ=;
 b=dhm90nkRU46nTxXHS9TRqgXLry/NJCAtbye/l0QbyZfaIYJmrmJWxvaBnjCvfAO8gW
 4cWRsb0xwzs+6Be1MXCrmff4E4BYnoK1sroh6rky0Gj7BZ/IkXzA0ZiKkBthyPmp4qMW
 vStTzA5xO4d/e7hOTqSL8PCsveHRMhqjNUlkQBUfkof0Zzs/YZHjhRj4frS93AR+CFFa
 eGQY/T1sFuKrpjWV0ditp4QdOEFWH30QANvlG30MwyEIkaYaEL0Kz65/7TG9Vw4P/ZHp
 MNDrNiqBPXc80A7cPo7XoXGfdtzG5TL6EziHOYntRcv6XVsTbUnh+VxNZvhItlri34pT
 Ij1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090491; x=1796695291;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HBgZw44Q8kkKZiaKqcnCF9RdjYsl4q6b9WLOwB8tiWQ=;
 b=BzBVOoaocy2+ZR2jFgNpRRcq0WvUJlSRuis7g1sBM8OTRkkAvmuXx1/MWVVIDYqOoh
 4cikErIcjvqjmoxwNd1aeKaN6JbwjwMsQ7FFSyUvGAuesGsSbQppE0UvhEzqOrw7RoO3
 pISikiS0hm2Kv6aP2ptIlWBXfCcTChHAB0cetdTffRGk66EqtIqq+UooxjRyK0srOQpk
 nezHeHSGOv+aE6WpMvIhfBId3BNzsZ3edIzTVp9SIa1P3wrW6ivHCUPaenP6Jn96Ax2M
 oD1DuKZrRnzKkg/7plfY1TyyfOh216cyyUgMI/Xso13afisY0zn8IRShiMK3ZYsXMpqq
 N3bw==
X-Gm-Message-State: APuU4Z8C/4OPcW0OuKaHX3qhpNM6m+Zh9LdkN1Ei8z8WASi6o/Q90SiJ
 emI8rfDn2nGn1yNbFSKe9OhOSOb6mX+Cv+zvvP8md9dqn3L80J0DzjEb2xycjvcZ
X-Gm-Gg: AZFdTZd8UGXbXrfQ8E6ulIAleYoV5njCHctl2nksTsKAHoJBm1T6Hg+t0oGrrsPSpAQ
 Ge4bVgzvOeXyq+myslWSOT0BeBN44Iq5JCHsoMb2G08Uxc/0dkDDaFvFnEaoYK6XPi7DMpmOklf
 LKbgZ0vhiPYSt6I4r2q5rwYeTg8iu4cvn4GP8zWQbbz4wvgaHxzinri2izjbg/vU3O6Cn+LoGr6
 bgWsiSXIgSiAEKYVihlfzCBI13fuXncd62cfWJGgITvTzm4FIU3/3rMPgLmJC+b40RJ13fyl2jR
 ksgqu9nEoArZVAiL1REYrJ54D0JBoEHiksO3O/W2O1E5inseA/AWD1LupULc+EK1tjZXDN0Wj2I
 to7SjsTxHVDRESp5vYemswXXoAcoA+z7K/gotXw0ZuN3FSP+umsSvmcmWrCfCOhV8pfZjngQAvx
 q2HhFW6nwFTjdbiFPHEEHCz+JgVdcTVEluGIuK769LlAgM/mmaHo9RHV0vHApUEmOjYJtA014eT
 hCAmzmk/34cf99vkXqr4qWml7orZVehFSqYDRC0CdpHT5414fbCud85w916js+hNWRJaV4g8nLk
 UhLenareROIZIRLeaIDnJnRmNP2PzY/ZC6+TttRG9CZNfcTeGfPtY4UA8UzMP+bza7ou+Jv32fE
 v7p/XhJtv20tMaeA0+9SZbtPolGvd6i4Vo9VG6CsZhthubxyvDEVkN2Jw1Cvlf+EiTZgPkXuj+c
 3YbkKqhGw3Fn6WTsnAEAoaIUHBnHworrtymE6dW2fhI0YjKu+ZE2nA6/aseONlDUaqWLHONrOi5
 3hY
X-Received: by 2002:a05:6870:248c:b0:4b5:a459:f607 with SMTP id
 586e51a60fabf-4bc7d56f46cmr32613801fac.6.1796090490978; 
 Mon, 30 Nov 2026 18:01:30 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:34 -0700
Message-ID: <20261201020116.1873731-9-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cachetools: bump to version 8.0.4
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
 package/python-cachetools/python-cachetools.hash | 4 ++--
 package/python-cachetools/python-cachetools.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-cachetools/python-cachetools.hash b/package/python-cachetools/python-cachetools.hash
index 50072a055e..5ea9aade9e 100644
--- a/package/python-cachetools/python-cachetools.hash
+++ b/package/python-cachetools/python-cachetools.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/cachetools/json
-md5  033d407f2c6216c9ad7aa017a36bb861  cachetools-7.3.0.tar.gz
-sha256  3f63fc208410f0c3a3b37883c4903ecdacd6f0b259134e6d2e82debd5b2e01de  cachetools-7.3.0.tar.gz
+md5  47a2c727aa7151a13981d8515c2bd51d  cachetools-8.0.4.tar.gz
+sha256  ce520d6f857f34d792847328f1a55f567650c34f86be6a99ba720330f14b9abd  cachetools-8.0.4.tar.gz
 # Locally computed sha256 checksums
 sha256  28c000b52b0ee27138a68ef778227e4057046e86b65f62f1cacb99b0cc49e0d2  LICENSE
diff --git a/package/python-cachetools/python-cachetools.mk b/package/python-cachetools/python-cachetools.mk
index a7b1917e20..bb17c7e937 100644
--- a/package/python-cachetools/python-cachetools.mk
+++ b/package/python-cachetools/python-cachetools.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CACHETOOLS_VERSION = 7.3.0
+PYTHON_CACHETOOLS_VERSION = 8.0.4
 PYTHON_CACHETOOLS_SOURCE = cachetools-$(PYTHON_CACHETOOLS_VERSION).tar.gz
-PYTHON_CACHETOOLS_SITE = https://files.pythonhosted.org/packages/5f/6b/6c1553e1e8f672f9423344a1915aad1537439ad3d14a3fbc1a02159cfd94
+PYTHON_CACHETOOLS_SITE = https://files.pythonhosted.org/packages/23/c0/8b8604ddbcc52916e4ee0753b921376d8f56eb7788ed08c0e204a1beda1a
 PYTHON_CACHETOOLS_SETUP_TYPE = setuptools
 PYTHON_CACHETOOLS_LICENSE = MIT
 PYTHON_CACHETOOLS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
