Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68C9606A682
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y2uElblv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=XMuO5a+/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7580E80818;
	Sat, 26 Dec 2026 22:22:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b4DDdNL6P9nK; Sat, 26 Dec 2026 22:22:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9C6EE80962
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798323752;
	b=ErsSn2MtYbvXJ/pSUWI+kAWacpvw4R4fH7DAvtsXnmFGkcu0BRk5uIriWwY/vb7XIEfA
	 DSMMx+46Trt5QBjDyAo/8gB1PZ/AhyI8m+6F8ja+0sa9vGTL2vNzuHSoQMuRQXZn+HiCM
	 PH2v/tir9C6zZSOLuoXio9p+MCrbfyqjXf71J4U4OTRkCDkVEY2wijFFc2yT6KkLweZle
	 5m5NRE3jDP/RuYVPQjmyw7YBgtkrTeAk/rrhcSOVBfJEdRvICYy9qx89arirIjGViFtUO
	 izjdvk5Ip3jBQJIop3XrvK7nZIYHHtOCwnFFFx0YVKxBKcV2lRlVAnmxFBV6PEpgpvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798323752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aokBqWRp4E27a6/Tvx7NMPdTKMqpQXBtju/eCA4w4Kw=;
	b=cg6n4lEKzsGW+cO/t2ZW1HPNmH71nZ0rkYvhBzyDdY6DGPQ9kHpItap7/Ug1fkZm/0ju
	 7+Q9/oxbsb91AqkBiOWaXKgxqic64vRYqvf/I8YxXDVvY8HuUEdX3QZokB4B8/469yMWW
	 JJnIauyU1MpXSWg+N16z3M7M356Zi+Oi2DJthmzSufupdUYXGv8Bi0XEXDRMZfCka5mAw
	 vVgbI90IDAilF3TuBhLvuFVPMUtWOGNIgFjrOiHkAYsKXWbqXnLTBTHgq7SGL7mqqM4IK
	 QskCosuKLRULyBHIucy2x+gciEnhh8EWQvI2VprvJd3xaZYDfLDYCx044OLKpsjafTw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="XMuO5a+/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798323752;
	bh=aokBqWRp4E27a6/Tvx7NMPdTKMqpQXBtju/eCA4w4Kw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Y2uElblvUvQvrG1dgzxlmYF5eb9AqmpG19ihXxJryTQsTVmgxm+igkgeN6fGUMsIQ
	 j1xELizPbp2pPrlpk2qopDG6tOwO8+e+F5M1SpfRmaN1+Z9ERzrvgd+SHORRTPRMub
	 ESTtyAGXDJ9s8O/NaktVU/ejKtFXx8ibFUaCpdO7g/z4Jmm5aihOSj/U6KGArmqX4s
	 S8D+srvuuBLgm5MRT02mYDUlYjvRlc9rfqi1NgjMp/G6B6jcV/JJM9Vi+e0v9BQOXD
	 uS4aVUWyD5wI3ZO3tY/zjhawil96jdrO2ZuZQ7F/H4PTU4iXtnC2c6tFz8kyw2CP8k
	 3yNE7NWj8rffw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C6EE80962;
	Sat, 26 Dec 2026 22:22:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D8742F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:22:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 132C280962
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:22:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5e0OLoGWKE7J for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:22:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 279E080818
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::532"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::532; helo=mail-ed1-x532.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XMuO5a+/
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com
 [IPv6:2a00:1450:4864:20::532])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 279E080818
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:22:29 +0000 (UTC)
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6b86fcbd647so5538688a12.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798323748; x=1798928548; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bzXRcZmA0iI2EL2q2B/KI7g4olPRoQ6XnMe+TII4/4M=;
 b=XMuO5a+/sZbgaVF5qo4h1jmVpojJAM7xRgSCoAxMCn7RK7HU5i+rpXu8XrPK01j5+y
 B1sWeEtamFv7ZH4TxaLDMbRAjIxUA2ARjaoZndJ9xKtH88jgfcG9BpVEYDE2AN1cq9Qy
 RRRWnR36LZzN9M3Y9kqLHEeWy7u37XydWsjSc+Q3e5KTeyL8wSAGSZv5/yt0YjPx3q5s
 T5TadFmZZx9IEnZhJRlaFXJXv+SrdsA5crtPuVy+sqXz80uwS0Wa8zYjki8nZiO/MXMJ
 yU5gR5/Hg0iz+iVz7rSdO3HwuH0ZUcGk6hLDryq/tkJbbFSsVknOUST/t+zzotQE6vhd
 StaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798323748; x=1798928548;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bzXRcZmA0iI2EL2q2B/KI7g4olPRoQ6XnMe+TII4/4M=;
 b=o/CXacL5wQMYqWiGVV2re06u9OsIiX0UuvihTMOE2Z4L0GiFekVajdGoxvWuphjsTt
 eRCN5nmyD5rmlv0CamTs/w8hv3tn004wiqf7qPTch569/CovPkElxpHNRzPW4OWvdcc5
 KfWE0lP95Gs53AfzKixFXY4qGQpnWw3HYbBqfkk89JDbK5Xa/gENN3H1sWxBmi62ToYh
 vPAl9O7iSE0nZEfc+hXDc02N641x57qov2TzLG6stvgkiHNbcxutlhb5yEVqKn0WJZrT
 /wPrCxoaUqdmcl38osqio/dzpV3TIa5drH7cQ3pKevxLYnblCWWLvERtuf8WhfFsAzx1
 X2Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErGaDwjoXNcBhYw0AclACuVGMP07taxQ/QXFktNFDmCL0Ro5DN2aG83Bu7SnIQJQhhX7sXuOqf+XeOU=@buildroot.org
X-Gm-Message-State: AB4q+uGpBhNqQm4kmK4T7uh62ISo418m0Bm+nPtY8NTU3PdiEid+F4Im
 px09Mihvsnrxs9B3SbsSDvhHLwyD/YTNicflt6e+NmIrAxvjkuBttFvM
X-Gm-Gg: AZFdTZcwQkkf86iI2Vl5hD1qO7/sg0zcSBqzQPQAT9IZyFC5T4vZaudW/opun9ZZ0fW
 0vl8hAro3/eUaMilbbAnD1swtu3P30O54mGeaEPSREhXqNuYc8ML7dgdmU6uVMYua4G2e6FqQhI
 ZBr9Sy2kNkldr21UoZu4GwKgxPEFYW84uMTrBw71tvBMbmnzDYSeKoRQJzZZu4kwfUsPPvD0CzB
 Wzwk0q//+IOHyeYTXIu2stZsbtLdtx+42RLSoZFgVnwrHQLt3I8+TneLa3YwKC0RsNs7OpTbBRe
 TQYvIkYhDVKO/zx1zq8/1EPO2YjnXVtN2Fj0YRqrq0/WEHwvFxNqYkTggmb5PBIUzRONvrY9uKg
 tDoGv3JNYFCUvpke9iw3J6s2Zfcz5ut89uhI6rX3rwSFa6jIah1FWtJksptpMF3HgC/BFFSNP99
 cKrs9hY47wiR0IPPqUTZDYVg7eh4tpuPg0fK0y5GCTrxpnA110k2oeWpREEGLA0VrtvyiASgpME
 xfLnWhe0i4vjA+C587SF37wKauHdA5qq9M+r7Wo7KHI2BOb1ah8FIfUXeQ1rR3R79LtCN5XXMQD
 2Ny4RaFY9+HMN7CxQIDazfq4ewgBLbh3PmCRK7PQqsa2noMAtGQGhSWGtzZvYUnVhUFl/Mwlm5+
 RWPHmimnphAbzx9lMPjkYU9MzWwsUT2hzAT1VCwRkAQbZGPhQTRM=
X-Received: by 2002:a05:6402:208b:20b0:6ce:fe21:f3a1 with SMTP id
 4fb4d7f45d1cf-6d25f42e931mr6765061a12.1.1798323747984; 
 Sat, 26 Dec 2026 14:22:27 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d2ed85041bsm4566315a12.6.2026.12.26.14.22.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:22:27 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 26 Dec 2026 23:22:27 +0100
Message-Id: <20261226222227.638462-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azAuH-zUCr-vVJY9@windsurf>
References: <20261130120355.2640326-1-yegorslists@googlemail.com>
 <azAuH-zUCr-vVJY9@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 0/4] package/mtd: fix build issues of
 mtd-utils 2.3.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Sat, Dec 26, 2026 at 10:15 PM Thomas Petazzoni
<thomas.petazzoni@bootlin.com> wrote:
>
> On this one I wasn't sure if __always_unused was the best choice to
> avoid any future clash. For the UBI part they have used
> ubi_unused. Maybe __mtd_unused should have been used (and shared with
> the UBI code?)

Thanks for applying. ubi_unused is gone: it only existed in the old
ubi-utils, which were removed long ago, so there's nothing left to
share. Today the macro is only used in ubifs-utils.

I took __always_unused because libubifs is derived from the kernel's
fs/ubifs, and it's the kernel's name for the same attribute. It isn't
used by the glibc, uClibc-ng or musl headers, or by the kernel UAPI
headers. Zhihao Cheng, who wrote ubifs-utils, gave his Reviewed-by
upstream.

You're right that any name with a leading double underscore is still
reserved, so __mtd_unused would have the same theoretical problem. Only
a name like ubifs_unused (as with the old ubi_unused) would be really
safe. I'll suggest that upstream. If they prefer it, I'll update the
Buildroot patch to the version they merge.

Regards,
Yegor

(Reply drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
