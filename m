Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B585606A697
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dtnnNc2g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7Gtks/F
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA93C406C9;
	Fri,  1 Jan 2027 18:17:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xztVOw2UTpDU; Fri,  1 Jan 2027 18:17:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 20C13406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827438;
	b=IcJ53Oo09C85t16vEjzFYF3+omV9bgFQsdHrd1CMLkdWv54108p/VlU005tYJNvvDA0R
	 7jMfGA8a3NRCmJfjs89RMHZfI4MHu43Gnq9YoJlcV9ew7UgYgaG+cH4xH4ap3Yakj4rXG
	 fBA1Vaql/x3fQgeiNRm8PkYvYMLmxtIJCkh/JW09LOnXXu2cgQrJHlrM0hc4eCTTPuOTu
	 6S2vvnIRx3KahMqA+nVL1/Mn3Zbt4kFi+tGy1ejFekZAwfv6sqDoWV58tC5XPZ8AL3e6c
	 fW0HSw6oW6QIxrU99q++yAbCafQDDYIWOSdHj/99STrbgU6uy7DuK5cgezoSOjfeX1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6bQYWAZwddrld65Rv+ZMoKt8RFqddlPjHWMJx4x9Jfs=;
	b=qXDZpNWYhw+OuPM3vWVVyPlKBPx5tECvC/PZM+PN5xfcuDxll4czYI8G8XV2kfxJ16Cz
	 G4akgJfFC+6q7/7z0HqC7C9m9xzIq0wZo7dCXu/HW2CPtQv9j/7yMiHpWgTKO+Splqcsk
	 pY4h4WsvO7mTm1SUyWHLFVUcZdabIfUvwWjH+yt4PHzQEeM5ggbXSMhvWAg6lWBX9F2T9
	 nHxQhkM6vwHTGCHndsdBll1GNP6OxCP4WWSvxmo4X49k1PeTxkF3dkl9nemQTiBq/lMqY
	 It8Ucles9TgXQFGLl1xOz1jwPoLNP3vAyWcMPY6UZigjq/zIMqcZ2/1Ev/9KfVJ3MgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827438;
	bh=6bQYWAZwddrld65Rv+ZMoKt8RFqddlPjHWMJx4x9Jfs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dtnnNc2gtQXcJrGS0+LWRlSqY8Ee44IgDbZh4Xppen7FInZ0WrLPr0LyhE7RbYg/7
	 DHd96LI36GL2NFuK7YS7QGCzBSqAWOJaAfC1j5j3kg4/j5qIu4L4/82iY7TCcTg6wj
	 FyWHN7AZTNo0w64PHYc52HpM6KsOg3IGfE17gnHeNvN8Ptq9HnJtupjPO9mR9eLsyK
	 gcOT/r+BzRvDSnSQPwde1SiDWceppUq8BdEahoXP2+SWw1xiB2cOCIiXHK/irN3TCI
	 on0KKcbfCGlHsmFNv/8lq2+gtwnFmLNPZmiHCaQAv3KuOLcUu6l8IYs93bh7pPNv9O
	 KnFVIZPm4X5IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20C13406E1;
	Fri,  1 Jan 2027 18:17:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A2F89960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8914C808BD
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id duLMkO9QdW4L for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:17:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B9130808A6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s7Gtks/F
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B9130808A6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:15 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so79257505e9.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798827433; x=1799432233; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oqqdR7froNkrzSqcsnEmVGsMBZKnr6Fz6zOPCX66OHU=;
 b=s7Gtks/FGRIdC6ZqlIx1rvCYJxhQ4zjrCPs2fF75w8lwJZ2HyM5A5b/MB8Dg0DQIzw
 PqJUBAer1QErPtYd18VpIX0IlKabfggVtmuOcEqieGR3Q6oFc4V9uQXtn4Kn3t+Nalkh
 9LYP68e4EWXG65muiFGaSX5k1GnrrFMuMEALqGWO8kaKI1xT9bPvIQ3YfhRjRTBOb7Hq
 TbU9O1iwf9s2/axjCHb16aKfDeMUImqeLQnF11/rNHEFATdSUrBJf1doP0mEA+GPuu4O
 AWRsCHhKPD4+9dTNF4g40c1HFtDax5uMax8xYOVEmXYHxy68lvtdFQIrOwttAjbcKGG/
 ayxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798827434; x=1799432234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oqqdR7froNkrzSqcsnEmVGsMBZKnr6Fz6zOPCX66OHU=;
 b=1ns1rjZlFeMQzzDDlXhuIhZHdZ6kbkeQxLruCc/zB5p0xhc3aHaP/k4HkMfn9Aa7hO
 auEpX//M1sDEjpN7kZ4H85hQ2B8pWzXs1Cx0TV823nC6/1rHSaqjtU55NiBXspx2yK4O
 04CXBfbDSmwI0nN8Tq0cxyalVomMzF7DZyFHjZimje7+vo4U1Vv+LYh5sYhsbNNHCm1f
 V8I9eWXlRcESu6x4ptBYoYaPRQRGz56mpfxNigpvysdmllYF3UbfUzsYSiwuvtavaDyx
 /V7TzDy0R8TMBvtkiqyiWEzNtqJJIoPHD6K3YRDU43jOVzKOi/jpJJW2vs5I3y6fyDKk
 eNFw==
X-Gm-Message-State: AB4q+uH3i1y97mCquiFDMF8tG7s29DCtDfntAwPkiEEco170bHIwjqth
 yszwxvdfQE6LLsvuWeBZIMIzJ+EB+KRVEJX6xXBky/b7wl3kY6gqgoaS
X-Gm-Gg: AZFdTZej8o/q/PGKQlpTfcDq7gcBuCp4V5SXZVMlDfW56s2k5xGXSU9ORpqGLnA8qkc
 KO0bv4vGkqGs6/CGBoeG29U/aPxPBGzkPtudk+/mtDEBtbEZ/KGk1CLm4BT+h29GfVynOll3GEj
 h6BVkvCfKE8AMSk6N4rLpFJlMcycyd+BcB06LdepxET8DMY3FoA/QntVniELDJgZ7ga5AlomGNc
 0vzstkfaS6Bf/lqPRE+ODPh8tJNuMCBmCirPiZIKQxW+zLVrlQ9MRf5pwKQRwa47zqUd3RReRFa
 5OCfoJU/H1G8WqaonyPcuFklfAXxMl5S2Co9nRStPuTbv7yz3HPt9a+5hD26r+gU124rS0ZmwWt
 ymC7NjkdLKxdHM1x5RAjwkr8otcojEPg6ND1Ywduj9br14BWWb9qDjVm9kRvi2OHWCR0AUSuIMF
 kDjUp/XExEWeVHgjT8CjlDnMmbbUe7UZHy9cV8suRS+g9+3yB1OBqbUxLJraHQL/1DwIfGM+9Ck
 BO2HyYWjm9WPAQHiDVBaYCkaCKV9ic6j+PbpaYFOm6dtkCwQzATO4YKgXiR5ttOJvOE8OLHzM0e
 C8QiHgBPLTWDq/Qlws3hBlopNVaF812u0badC3ld9vQ/YUUVALdmouYl4jHQPqo+nDTDZ9kW
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id
 5b1f17b1804b1-4bdcf8c6ademr500890485e9.35.1798827433578; 
 Fri, 01 Jan 2027 10:17:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm1042720045e9.4.2027.01.01.10.17.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:17:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Fri,  1 Jan 2027 19:17:11 +0100
Message-ID: <20270101181711.4002580-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179830000396.3125045.12396092043409754361@benettiengineering.com>
References: <20261119095629.1990220-2-angelo.compagnucci@gmail.com>
 <179830000396.3125045.12396092043409754361@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 2/6] package/python-rocket3: new package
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 2026-12-26, Giulio Benetti wrote:
> I see why we need both host and target rocket3. The password hook
> imports gluon on the host. With the admin application disabled that hook
> goes away. Did you check that the target can still start without
> host-python-rocket3 in a clean build?

Yes. I did a clean build with the admin application disabled, and
host-python-rocket3 isn't built. web2py starts on the target and answers.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
