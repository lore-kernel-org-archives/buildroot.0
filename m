Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66014606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U9uYZpIC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=NbH4fSsv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE3DA8083D;
	Wed, 30 Dec 2026 09:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XG8YlPxgW4BO; Wed, 30 Dec 2026 09:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8D16C808AE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798622581;
	b=tXR1l2ccvECTaJsgZO+2bLNHuuTnYSVO93mIsJjuKzBmahKDrhGw9hLfF3MxXmbBsn7l
	 2ZTRULMgUGvPUOTtsSH43KaG9k/gR4bIk7Q07hnGKLrlc4PwhIknnTX/jgFj6+Xt/2HuD
	 4m1FHoi52BWuqX6JJMIlupf0LuHyrPVhlaOVXo7lk+trKaPf4RX/HXt7DgDqIc2xP4bYD
	 4kLPAF7UXWUVLG4b8uwdgtTomPGdmfIvbi9sIhvR3k+wL0H+pyWAiQJGYNmMIixiWPZXF
	 gqHaFottWtj8q43EFbtEhq7Iv2Yn9rZujb2vO+4Vr12IakIdfebkhCdBHYpZ4Fm6vKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798622581;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=gUQh3xbiGvH1WVa7eoLOrHBb0bufAx70wV/kYGMNcKE=;
	b=rKpVFh6bVZkslSwCAEK9khnaku2WCKkjJ9CHARo5AiCnaIz97ERDn+FrQAm0sAt/5mJf
	 ggyPDL4Fkws3/kOcIg7sjOJ+Fjv3bbNKs12dWo8N1xN85UyDCKL8n5ALyU1S4CDPhJMs/
	 2TDJ3zO7/8IM1lU4qlVkVyI982psnCr4CpTT2PTo98lj/kfgDnRQE+ulzniIC+khDPlhV
	 03fh8FdhSqJXY57MXpfakDMk+ph9sm1drWDbsh6OoHP8zSxVFByHcX8pcKFwvs7sRlBWi
	 yN/fztt7XdMHN72mtOU/egRra5SUfy6vox/Nd0ddlrYz7zi1LZKko0xx3CB28XS5gcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798622581;
	bh=gUQh3xbiGvH1WVa7eoLOrHBb0bufAx70wV/kYGMNcKE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=U9uYZpICXI8spfQeAPwHSwz5OZqO7GznlmxAmxDRIQlMnD0N1eoGXdVhMu2a1Ydt/
	 az6gRYLQ0ecgwnAed6XvBnhCFa5qg4t3TYo/qVzdGLu/6E3DPVNo8EufgnsqD08kV/
	 uLrXpALTy+3c9kSPT8fbL42mfwMyH8mr9HSePK2N8NNeTlyo51alHJTVkoGv8eyiEg
	 SiqJM3EMupmRhw5CUXdlEFwUaTsxzgzaWxILbVKbrMPuFdUNsoJduzCX+1ro1tE4mC
	 yPebddhXjetvfKdZ05fvwVOt8WHACxNkwTxynYGjGWdvv9momuRh+ubmdxDMV5E/qm
	 74wprlXmwV2Tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D16C808AE;
	Wed, 30 Dec 2026 09:23:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E313D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:22:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 403D34018B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:22:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ha6jDJKHUDwA for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:22:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1950040135
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NbH4fSsv
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1950040135
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:22:57 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so803335866b.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798622576; x=1799227376; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5aA+KIiKJxSysT1L7m9+odqX4yG4t6Wpxm5XmYfBG0A=;
 b=NbH4fSsvt1BkUAk1yH7wrzU2TeS77E2qU8uMbygw0/lr8EgJ5D89Oqq92ljnpinJcF
 SEfhZPzhWhjVvplf7sri8xGPsBmZisCZbXhsE2ZuI54KDZnd7d4OX82kpUUBF/xtetFg
 CJKGN+AVIOvafTUv91T/d8LZeXPj9uIVUKc+7cEzCECNF7PtWMjbRrOH6aLuJpy+b0kn
 XzQZaMqexW5K6GRxfISlaZIMjl3x/sPOB+BfferDRc74ZopXo1jut3OdsXYkvFTeL8yZ
 +7x8jAwKs4+2/Im4zuZlorHJnEd0uDxBmGrB9Mbi0lMZfKshssiz+6YhZMSHyhI6kwxi
 NRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798622576; x=1799227376;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5aA+KIiKJxSysT1L7m9+odqX4yG4t6Wpxm5XmYfBG0A=;
 b=vaOvtudVYqCs84v41t6h3ndKs/OBUWxnLgMmOWIBUrC+jxsubaEvkfpDBQCfGWTrLQ
 etxT3m7MV81XiOx/SsioMdeAbLRXROm94aNopgibgEXmMsLt3irFXB27xpVs409pxxxS
 Q9ew3G82tbEedyaX0DmBWwxmy3TRF7qLezOZsra/b1pPbLycdBQj8OMVBKlz9NNLbp4E
 QGAVlSmwAgG2BovTJnZ4SnYAxIIwJoMIgYeJzuMMFqkvTslxSvj4EOFrEY9SvElvdUaF
 9NbcIhbkYRFPkfwSE6SsQsP+3o1BzBbXkmbHcB5F/VPEFi+oGblJhePgkwLKXqadqB02
 /ukQ==
X-Gm-Message-State: AB4q+uEo/jEbpvSXgoYHLCuT6ZlKurw85UDCk0dWZKuflIC3h6jEM4LX
 oSCUD7bbpWmsZS4bjLFxysb51EIis+K19AfJnXV3eL4eO+a+XL+fr0g9E1fgwA==
X-Gm-Gg: AZFdTZdnFB+lq8d8eiGEvyM0+8VeFSc8UTqn3A3HuNw2MTE6paOfu5olxHQurj1Hn58
 HKdWCBMNvH9ItETsuZaVu5DLFKC3Tg9cOHcm6+EIm4rj6Sqw2I7LJCHAwglks5YigZotWC11fA9
 HtyTJFrZbqqSBnw6iBgSy6R06QwSGJolUY+Z9L4qxwsjnoDkClrtzr/ssTYpOuPhxgwH/6dtWv4
 iH0oYbVquOqp+xOj2LqsAxGG/AWpFkQEsXmotocIslGcBfRIHl9tLOmwZCIrCnivWcEuFSJu+Vo
 xAJqmABjcySo1dd/afAUYovAccAs/Sq+JzbM+ju17ExNBry7k5ZmDbojclnNmvzfi4m+xL2lcXV
 0OIot8/+KNLLG5OGiHmfm1JVYSVdGKdiWxtjCylsy5lyrotfhGy41YUdJMONxmuCOCspNf52Pb7
 Z4Hy9jBcXwabhkGsDmt/fEqFF365JFR5dUkrkoD2dGgSLaAioXg1giimrFw/EaIvUIH6DHe8CRA
 kUS+WDKZIH0GTpKI+/qJLFFE+d1tCpQPZ4TSRP9kYrgrqAEyvrzJiOdm7NHUSBVKBT8MIs1UolH
 RHlUwSzDdxZBS8tGnCuxXOkDjfLgrkBuh/nfYSzURn0s7APQNvVLV10ujc/sEQAQ9xucLEXaDDf
 V0Z7Lxj1RLMvsapBu+jDWGSSCtFC8b5deX6r9NFx2/eAZRd4Q8Ow=
X-Received: by 2002:a17:907:728b:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c59ea829566mr1395681966b.29.1798622575531; 
 Wed, 30 Dec 2026 01:22:55 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm969205466b.11.2026.12.30.01.22.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:22:54 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 10:22:53 +0100
Message-Id: <20261230092253.2340277-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230092253.2340277-1-yegorslists@googlemail.com>
References: <20261230092253.2340277-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-pyroute2: fix build without
 host-python-wheel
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a patch, submitted upstream, that drops wheel from the build
requirements, as setuptools builds wheels on its own.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...op-wheel-from-the-build-requirements.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/python-pyroute2/0001-build-drop-wheel-from-the-build-requirements.patch

diff --git a/package/python-pyroute2/0001-build-drop-wheel-from-the-build-requirements.patch b/package/python-pyroute2/0001-build-drop-wheel-from-the-build-requirements.patch
new file mode 100644
index 0000000000..152cf65cf0
--- /dev/null
+++ b/package/python-pyroute2/0001-build-drop-wheel-from-the-build-requirements.patch
@@ -0,0 +1,33 @@
+From d04c9f49aa57fd300f749cb0ca990442e7c6f248 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 30 Dec 2026 09:50:53 +0100
+Subject: [PATCH] build: drop wheel from the build requirements
+
+setuptools builds wheels on its own since version 70.1, so listing
+wheel only adds a build dependency, which breaks builds without build
+isolation in environments that don't provide it, such as Buildroot.
+Require setuptools 77.0 instead, which is already needed for the SPDX
+license expression.
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/svinota/pyroute2/pull/1529
+[Yegor: drop the pyproject.minimal.toml part, not in the sdist]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index d734da04..f26c517f 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools", "wheel"]
++requires = ["setuptools>=77.0"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
