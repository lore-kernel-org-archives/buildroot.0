Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF91606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DcYeMsFq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOXhxXG0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F27C8810A5;
	Tue,  1 Dec 2026 02:42:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g8i0F31A1RKD; Tue,  1 Dec 2026 02:42:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CDD95810A8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092959;
	b=IYgLllDgFGTbPY6V0AAFwtlIlMMbV+rssvxfYrtyc5NJvAoyBVdnbssaLZiNqjMjPj1I
	 AHHHJuj2CVpWJa3fKSLUyO/hzfNDbSR9CU/u+jyJJEy3a4FuMYauJQ7akkMi9lgX/6BQs
	 PdCPXqLeGoKr8HT3Y4wk29+KaDHzePmWjm4E4653lxma+vXQ3qXJyLFqKRMb+4gOfQzZI
	 2jjEsBzyJyqyqFuyD1+dINBgivHm2Qn85LnUWA5EHqxWgmVWXlI/9y0fo0QYrPXOYqdxw
	 skLFbHTXn8D1SYCVqVRA1wVtuobVVTwrFQw92aNuzkqJdLPRx82MQhHeuzMV1paHwKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092959;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pPBXXXLMdDcs7aODo2wae4VszF4lALsLg2O4iCQ9adE=;
	b=EvLw6ZzUY0DAocvdGSG/W6SD9xKVja9fEZuNT64V7JSZFFOXyvi9CMygiqU6K/Y5QOIa
	 WLeovWHgKiwrbzw0T+szMmqYW9KVt0gxUb14+0xSelGVwTeQsrtQ43KzDGM2Qf1oWivZC
	 asXnzVQ8d5kAbGTYY6+ZlxcNxyUAF3xE17sDLT/nc9qDNmv2P9qSFWuHhJGWEj5xShh0S
	 xwtfzDDdap2bs7v1VBqSaW2ibAO3ZLKW4O712pfcejgbz64nT7TgSFceJOkezziKpq9TD
	 tPyjT0yERz8SYsnoT0rbmKfvsVO7pVx4wGzxUeOz3zn0fjWfT1F8O9Hn32uCav8yTtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092959;
	bh=pPBXXXLMdDcs7aODo2wae4VszF4lALsLg2O4iCQ9adE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=DcYeMsFq57Ncsh9adEiGQz0lRNpyUu0aN2q45ysFqyi/IMZXTbjoY5Ec+LlKcc5xD
	 wcBQcbX6YSzRqRUzEuWh2EIOLq7Xf+ADJfDSCGY9nsagtmDvVAlYkUJj0Gf8orRTJn
	 59sPuKJQb57PaY3qaAJ8bz9yC8T/PozlVsrcpFFgWtxoKEUub+t4HwXp0ltadeJs6M
	 W+WCKmJ3o9NtvVRqK6UojrlQDZtok8gvLRcVC4XglhB34F9PIBEnpQ5N7/xNlPS730
	 ES2M/w8vOrfFPxOlYrZEAHA2+1eApo/6/ePgngsqnMaVXuq8GH5MLNcvCQgOa6TyIe
	 P7UkUUsHpZpiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDD95810A8;
	Tue,  1 Dec 2026 02:42:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75125373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 57D2340079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pjSufnZwbt_z for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:42:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7699C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sOXhxXG0
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7699C40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:33 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-8451a619da7so6700799a34.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092952; x=1796697752; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=75r+pd5/VwhyBAe0jgN/zrhA3Ue55odUQs6cZ2w9574=;
 b=sOXhxXG0ic+bO7ByEKBBs9yTrvhs3C714E7T46V//sCLCHHnSa/EYwVWG5mICyTC35
 4n47fSkVrb6190AMN+huyuZPPD7xoMGY2/7TAg3F7AiTrYL0qTOjZEh6Y0oPpel8R37k
 q8hNT9rQKbm4T6a8xi//VA3cUpHsIjfsLb0i5hPCLVh+E2CsDJWg6eACsSmEnLY/UR4X
 s8frjOKS2csFdhA2PiVG476TWAcry1B8rH802oBKI03MSP41+Lw6r61q+UYjUwuJVJgP
 aOyAV0uWbQCHrXQUoZhDnvmC8uR0ZWvpeoon/n+fK47JsAVw+I80p2Y1PIFGr+0GD+bO
 OUjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092952; x=1796697752;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=75r+pd5/VwhyBAe0jgN/zrhA3Ue55odUQs6cZ2w9574=;
 b=PD9VSb4moFAt88Scp5fXOzX0iiBjof2JpZOK0ysI6dw+4YLjAGxUq77AIQ08UEmztp
 /Qxrb27js60O6BdvugvcR2IE2rNFMwCuVdLxmL0f4LVnAx/3CPSg50WxhJZJDfvXyXjd
 dT9tngli6fGivSmZl+lPeUdM1POZ4RVn1XCnyaqWcvTEe9Nc8o6P6J5AIZqppC24UXnS
 1c60mMyaX4R4gSGX8EUFWN5zlBRHIxVOcSwcigutRP45s+AlfZspM+DUq/1d6CSbD5ko
 Y2iaV8KpYk7FNtH/KfaHRM6x88GothHMXTI3xVLZhtXRHo7n0RET4fXhrr7pZiXZecbV
 VeCQ==
X-Gm-Message-State: APuU4Z876HDnuh6fT94gSQDR9/rgM8N/UaZIJJeTIfVhd0mq9DSkPE2M
 /WaJZdyloiPHlk2pJXmSdpl/IP8tV27i26+Cu6Fx6N7CJLE2Q/GZDm72lFvqfyu1ALM=
X-Gm-Gg: AZFdTZc/eREKyiOqjACpUgl3XM2yBv5qXai1D/SNHZGHdh0fz5P7LXhoN8XlGAyYWAl
 tQ6NjZu5JRuOng1c0q1pfbpmYTvbBJisejKn7xA4EExn/Iz6iCrPIVlMvT1958x7GkrfPdeRo3R
 cLlABKC1Uq8oVRkK7cLEbe2YGHvhMwKVZ+LNHR3WM4W5ePgyYY1TqzoxDCcf+0/WNVC1UvpqE9F
 hj+jsT0wSJAezbxTO0c8Zvj6qeGRrIPWt8O/fSaDK5eWSor264iNbMgDrQXtR8Njzia9+tBGq/C
 ywTOW9ZyFjIzdow+cuwLopjtuOo1+qJ1pw130jSzwsJ5yYf5LDrPx3QsEnRLY2iCb1fO05hqkjV
 FC8b3xe1TIZU9rsjczVtq8jGUaOBr/aYB/K29x7dTKJOEh4pHqEPk7FFwuyYzPWVccRybO6m4UG
 6K7Z6Jea/OrybZJ9afRHtFdEfxDhUJHERAtZcpIOU/3vgpaR/1F9j4n7ELvjVfSlZXCfVSnuNXd
 p2YXzLEsyT9SUxLKo8xezF7B50b8tLk4x0OdujraQl5Ql7tLBP5Ywocp8BCiIpH68Pc/0aVTqmw
 lTATZOefYB/12NJ7PyyGYC267VrOKck9Xxh4sSZb7Z0FZf/gYmtJqYbd0T8GYTafxNeLqv0NQSg
 itjJcTd9+eE8x7FbyYhKEN+Sm/LEfAx5nC8yThlo286csLwWcLQQ2gfl8WHVlqV30D+UOaavXsm
 uyIIESWeDauPrv9nms/o/xURSieIriXaAz3v43n/zbogMz5EOvdC7X0D8febcnJtfSFCT137sRl
 yY=
X-Received: by 2002:a05:6820:820:b0:70e:d5d:8712 with SMTP id
 006d021491bc7-71b395639b0mr29949009eaf.70.1796092952139; 
 Mon, 30 Nov 2026 18:42:32 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b37ea818bsm24914023eaf.1.2026.11.30.18.42.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:42:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:42:22 -0700
Message-ID: <20261201024222.1876061-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201024222.1876061-1-james.hilliard1@gmail.com>
References: <20261201024222.1876061-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/5] package/python-platformdirs: bump to
 version 4.14.9
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the python-sbom Hatch hook required to build the wheel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-platformdirs/python-platformdirs.hash |  4 ++--
 package/python-platformdirs/python-platformdirs.mk   | 10 ++++++----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/package/python-platformdirs/python-platformdirs.hash b/package/python-platformdirs/python-platformdirs.hash
index 5a3d25474f..3e85597fe3 100644
--- a/package/python-platformdirs/python-platformdirs.hash
+++ b/package/python-platformdirs/python-platformdirs.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/platformdirs/json
-md5  512d112422d0a9d29b41e5b2d0693557  platformdirs-4.14.5.tar.gz
-sha256  32e9921db7385aa8169bee4fe9501923e5715ba9fb7ea3b9c69b0d8e0639f7a1  platformdirs-4.14.5.tar.gz
+md5  d029c9c59d51bb7696fbfae39da9e80d  platformdirs-4.14.9.tar.gz
+sha256  c6b188e03ffd4dfe1bf8c4bcb47cd94711af244a9852dbff60297bd753684d5d  platformdirs-4.14.9.tar.gz
 # Locally computed sha256 checksums
 sha256  29e0fd62e929850e86eb28c3fdccf0cefdf4fa94879011cffb3d0d4bed6d4db6  LICENSE
diff --git a/package/python-platformdirs/python-platformdirs.mk b/package/python-platformdirs/python-platformdirs.mk
index 3d10199e81..2fc7e667c1 100644
--- a/package/python-platformdirs/python-platformdirs.mk
+++ b/package/python-platformdirs/python-platformdirs.mk
@@ -4,18 +4,20 @@
 #
 ################################################################################
 
-PYTHON_PLATFORMDIRS_VERSION = 4.14.5
+PYTHON_PLATFORMDIRS_VERSION = 4.14.9
 PYTHON_PLATFORMDIRS_SOURCE = platformdirs-$(PYTHON_PLATFORMDIRS_VERSION).tar.gz
-PYTHON_PLATFORMDIRS_SITE = https://files.pythonhosted.org/packages/d7/9a/8475be631fb33ca1466915e70fd594c42a4e84b512db650eaa14f90fe75d
+PYTHON_PLATFORMDIRS_SITE = https://files.pythonhosted.org/packages/d6/96/549558270586699a271a18b1111482dc3fc39baa0ef61d183e230d2c961d
 PYTHON_PLATFORMDIRS_SETUP_TYPE = hatch
 PYTHON_PLATFORMDIRS_LICENSE = MIT
 PYTHON_PLATFORMDIRS_LICENSE_FILES = LICENSE
 PYTHON_PLATFORMDIRS_DEPENDENCIES = \
 	host-python-hatch-fancy-pypi-readme \
-	host-python-hatch-vcs
+	host-python-hatch-vcs \
+	host-python-sbom
 HOST_PYTHON_PLATFORMDIRS_DEPENDENCIES = \
 	host-python-hatch-fancy-pypi-readme \
-	host-python-hatch-vcs
+	host-python-hatch-vcs \
+	host-python-sbom
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
