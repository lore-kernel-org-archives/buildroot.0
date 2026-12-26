Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02809606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WAbx1JPF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgyUpY2v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C235B4065E;
	Sat, 26 Dec 2026 10:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g0qoJUVghh7a; Sat, 26 Dec 2026 10:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 000E94064E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798280655;
	b=NEvsNRteZFs9mFeQZCHmx8hJ3FtC4d9fjcPwbn5uEwNvaPQz3EHt7npiEGIVW00A4lko
	 sRuvTyfqglv6ucKMM4QKDJUxR1PEmT3LNNhChsKAaIR2PKog0PiNSEB+j4isEHrPTJSOc
	 BE73vNiPPy3d+Bl2wCI7WWTRUV5DuhtWIQbRtZOc79oib40ZpLG2zn3lWVlp4P+xpHXlL
	 eQ4W0F1VAg+F9xW/ChVpp4TMKz8qiifzvd6xEZPwcOb5OCsjH55eAl+iwcfMUtvGfo4q9
	 nXflN2k0owwpwJMFf8xgijOeA9s6dmR1rhGS6uf0KICtrGvEGZt6joeVUxzMsfH7/LA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uX5hKMaYESmbFpb7lOrDHy5tZfpmKqpCmctm66BQ3bw=;
	b=cuq2OcdsukYasbhFk3hIl384C8dM4hAQWk39gAi2wMFkvUulrNw2A+60Jah5mRfWhfi5
	 tt3zkiDJUKfdtAGPRoiGSc8ZXzIeRgrrMoy1al23Gl/fB7MaoO+Dt5xKneCI20md7RwM2
	 S/wLZl+/CxXyPsEb5/hJeGtgYVwWAOnGG6HqqtzctxGrj2+Knn08yb7NeA7GbyrZP0cPj
	 mZ6ZQx6JgosFvTQ9FHyn+9faJYFM6dRkanwlpojSVB0n1UG+EpOd2suJrdYD8mXRUE2C/
	 3y69D5jcQcNBS1Fhd9BUewy0lybzXaHcuZewRjnffMOC+1mszG4cAkwx17RPQ/3WOFA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgyUpY2v;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798280655;
	bh=uX5hKMaYESmbFpb7lOrDHy5tZfpmKqpCmctm66BQ3bw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WAbx1JPFrtwDWiyZs1+0AoeCRUPZTNSVOlP43LC3wfO7cf+FecOCuBbivstFyym8S
	 Xxix9VHh/PSzIQo6GtNYPScKRviWsg8FKkQgIBhXmxFLim7IMMzqiYvAQN5xfBuC/C
	 1+DXu7r/PKvxGUeid3urSi/6qJxxuHS0CCIrRBRJU94vsreVwtaN47HNKvjCrOVGkk
	 i1E0S81IE077/poBhO8x664aQ9uI1gevlDNkPqDrlXpOfnI7UrTgY0hfmYEPFB+aOf
	 5h8sPz4ocoIUK1S5YRwGygiFY0+zSz6C+x6bplQvLirV3kip70rNk5Pa2QbOgUv/nS
	 tykglrgTylGkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 000E94064E;
	Sat, 26 Dec 2026 10:24:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2930922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1B5804064E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PbF7YdfxxBoG for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0BA54405E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qgyUpY2v
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0BA54405E8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:11 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so32600705e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798280649; x=1798885449; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+hl9HhgvSdcybeRJ5rhrQpHAH2yuZiq5Pul1aG0BZr0=;
 b=qgyUpY2vAYBepighkHcDF6YYyHo4uaQytlAVln7JfsPAoZNT+/U4fWuLi1qghbggjg
 sPa5PfAvuApH5cFwVk4a0IBoN+L+hewwvBNPOW2zHSasuEDeKl5syI1vRcJN2b8ejSWx
 olljjosvccAFGLHhJhwckU7dgpYCIDxlrnD1+xCHe2O1rx3zHvnnFL0vNvU9z4UlVquX
 GIoEOk19GffzE30ERYa5I4TDwG6/JmpXOzwuPFtSYXI92PQzUYl3BWvXIbC4zi6SVASi
 sjnWr+H/U6mZWp+2a4jzEnkwDEmtY7mEae850n+P6347RLQC1ObChYLUX49zKfFezxF2
 eurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798280649; x=1798885449;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+hl9HhgvSdcybeRJ5rhrQpHAH2yuZiq5Pul1aG0BZr0=;
 b=YidF2olOWA0IGZbua63y37zkPH2shnbYnDH3lmPwqY4uezO5qWc8FI/58DVjw2AqSe
 zA6r7I7OorpnZN6z2BHx/GCOS3awFtuyue4qtRV1ssUlRl664PRNGnpz/meFMq6ucv+8
 ogc2WduPdOM2Ia36rpflBVwLAF06LAcvX3FTsSOXZ16l7nLeXyB3NulB5hixlnH3VJQ1
 P18L/uAm42zmpXRgGNoBGbbojcuifzTXL7Max8KK0NrUdrE4CP7fN8qB4SPIQw/ihHl4
 1YIG9KLeecKls5Kuxw5ST5Zvyiy19GcFaYJvkwrdtd9D/teAlZkaxzq69NapXqJRaOYi
 wHyA==
X-Forwarded-Encrypted: i=1;
 AL+hErHSiTPBmnn8YC/orCU5zS0Da9q5TKFAr40J8rJQjjnqwd41u/pwIiuUr/HNpFSXpEKRL/387qbyLAY=@buildroot.org
X-Gm-Message-State: AB4q+uEHTd6G3Ac+yEtePrFbcjeMfLJJ52tO43O+6G/rNJLzZGEDRtB5
 pR4zv/XdXd/fd+Gzb5cAZI/jBrgXhloiCZ5CeftBA2yoxoTLjjiRJghG
X-Gm-Gg: AZFdTZe2SpKB9tf25RuJ2JsElhfd9d/xw1g9xvB6BA0pAqkGZ7P5i9By21hUbTNVATR
 kqdzikBsBJ/6HCB5mFpaIsFKEU3f3gaiEwa5lSjFsxuaFMxLYvZVfnfeNDgVKhyrWVusDJbBxEU
 uywLIHaIit3+L4wRGg91jlKGMfCiorYbgiqy2CpyaPi3xjpl2Abky6az1xrXG7YcV/EDbrwp0tT
 ZY4F7lQZP9B4rtzaN8ajueZMBV/kZEIPT3A0fZ1r62ldNuXIfGhb7FZjVxIjAPnv1EuX2XfEHDY
 Dpts8Jjez64aT20xi/NOI6blPybZ+VsF/hODpgn13qOkNG5psr3DOov2RPZA00h0FB1PWcUU3IM
 ogNkx8l2m1IRWrNGPy678dT3r8323eE7/mQdN+CIvOvBEHuEtXn22vwQxiuM/J6HZm8siEvcRcM
 LTiEjSPPmNl0vJIQIB+w9OuaP5dV/bAw0Ihz0RIt0vJjec8FZWJPIb7zwSPnufH/pYEnoZ78Ol/
 TLbI7gYlIbmIFKikOcBCg71Z0YkEgOFHeVbldkZ47Dmn4vPqvd68iz0uCp2fEu/Mp+LjOevWBaE
 4epmTOeS9S9RJ7TH1PQ6TSGILZq6+6PjWwDc91QtXsr7j213dW+6DuFz5FK6dolT1RA7qxj8
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id
 5b1f17b1804b1-4bdcf8d67e4mr229818345e9.21.1798280649434; 
 Sat, 26 Dec 2026 02:24:09 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm48103443f8f.40.2026.12.26.02.24.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:24:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 26 Dec 2026 11:24:07 +0100
Message-ID: <20261226102407.1876432-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay7r6LplaRF3qukh@windsurf>
References: <20261121165037.2913283-1-angelo.compagnucci@gmail.com>
 <ay7r6LplaRF3qukh@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/swupdate: add embedded lua
 handler config option
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On 25/12/26 23:21, Thomas Petazzoni wrote:
> So the idea really is that doing this from Buildroot allows Buildroot
> to expands the path, and therefore allows to use
> $(BR2_..._EXTERNAL_PATH) for example ?

That was the idea, but it already works without this patch. Buildroot
exports the variable, so it can be used in the swupdate config file:

CONFIG_LUA=y
CONFIG_EMBEDDED_LUA_HANDLER=y
CONFIG_EMBEDDED_LUA_HANDLER_SOURCE="$(BR2_EXTERNAL_<NAME>_PATH)/swupdate_handlers.lua"

I tested it with swupdate 2026.12.1 and the Lua file is embedded in the
binary.

So I'm dropping this patch. James, is there a case that this does not
cover?

Not Applicable: https://patchwork.buildroot.org/project/buildroot/patch/20261121165037.2913283-1-angelo.compagnucci@gmail.com/
Not Applicable: https://patchwork.buildroot.org/project/buildroot/patch/20230919042236.557974-1-james.hilliard1@gmail.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
