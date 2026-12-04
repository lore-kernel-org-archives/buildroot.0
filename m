Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1DB606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XpIaqci/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE29A86035;
	Fri,  4 Dec 2026 13:03:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nxE7pTITypoh; Fri,  4 Dec 2026 13:03:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E665D85FC9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389428;
	b=s5xtlvQVU7ogn9FYd6nkh+MODUJUf3+glclsAUjAjeOF6whsT7M+c+CxuZp2+e1kMWdn
	 mMWubnRd+HX1z6SeA/FVsJktbWMhT5qJyQmwUOEuVsiDqljGKUqlMBH0htb7MeWW+3b9l
	 2npV5TRrBPpyDMEPH15P46NYWlaSgVTdLM0nON9E+uYEPZuU1S06macQLUiggNLAvRoNr
	 KamZ08B9Y/s2P2ZWepb88I7NqYT3MSUN0xJCyXtM10Sjmob/n36ygUmywtGCvYyCOdMWG
	 mUquPnvsKr7hHxcuEQSCcEfdCGRu4dsgcWIWpZ5yET+y8lMTEQJTXFOCxijlLX+mEMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6qVA69bBKm7Pyh3Ip6aLDcYFS1SJlVhet+m/KZcZ9fs=;
	b=bAIGwgFhYTWFqJIUkHTIRc2ZpqVoco02USYjTksA5H9o5GV6NwYeVmg1lTn15uaZRcBD
	 BzVXAJXucBV3KSpNY8V2W9Msd3T2f3w4KvAKdfCqS362vFhudaQEfFeMWBsacXTKj0vfT
	 bbdYgDn/BtuPhDO3/mqllEsFHWXOUVnNK2jOsMB9lMhIO2bhOImZlUlwKzyzLORtTfUn/
	 2vIHxPPfblgEcl/e4bsiHPa717J3DbnAl9/RVCS1EhvBbvqXqPZ9N8FnYMTZFWj1PuFeN
	 c7nhEs6I2/Sfh99C9SRLgQsuU+lr/yorejTr4n75wfMPFXWYcZ9peoRa1s2V/clbCmA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389428;
	bh=6qVA69bBKm7Pyh3Ip6aLDcYFS1SJlVhet+m/KZcZ9fs=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XpIaqci/+DGZ3kFTH/Bcbw0fzclu5cVck6FwYYv0dKOEa/4iKahllngiMYBu1B/aK
	 xbb+UnO6EHN01qeD8sC1DYyER4vWHtC3V7gGkMlUY6OAFUmnj2MZtBCzTyJUZhu8F6
	 y/fO6vY9wE+T2rINoMJIwWWDYx68NMgKXMw4n1CvuIL+OD4jWT6pNr3xiODp/yvt6Z
	 HguYXGoG0QeoW3AghJ/ibx2nZ/8xvpr3aZBnWzowf8UQm81byu3op9J+1LH4FxfO+G
	 InCSLPK3gJC3s1kwbjzwyfsJZto6jse+IJcif8Jo4h5E4EcIEYwXWArVW2fa6Hk8SZ
	 c13Mg932tquIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E665D85FC9;
	Fri,  4 Dec 2026 13:03:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1965A120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F3B2840E91
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EYsxATQe8zCR for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FC0940E8F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2FC0940E8F
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:45 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so15284375e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389424; x=1796994224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CKhN42DSUG9Xl6rnEjZUDq1834tiGwFd/4eaGU6aDtA=;
 b=DCVOCuqp8ydIFajjhVMmBU4gFaAkkoEHX3eVuS3oIwz8iouLHwEQn1mO4E7nEIv8Bz
 uQY52aw/j2XoIcZz5h8sII0yNgzL4W85cwV7YNJo7xuXK17V784aWNrmacn68+tagDz9
 T2TNu+UvOKiR+uKyyy+TBbIwKxr8v9i/yh9gxEzHjBU4CpdgYmjzkSfj8G6+cTxz5+Su
 JfORtuAgMhkLqfQ4FYZ4bdmQ+z2Nc3WvvEQbAphoAWxQh8n44/UO0v6jh8fVPu5S66MQ
 ih6dBcSgUJ+Sr5bd97/N4Gz9q1qY2oOQSoAN4q8D54CCHC+DkNG5qQy0Q0qfwxvEZEPo
 hI1Q==
X-Gm-Message-State: APuU4Z8Yyy/FQkwPV4r7vIRmjcGbJajt4+Bb3Emm4qsRZAqtN7PjZ98Q
 BQgZSOPEkqX2k9b95LtlHhGeGITyJ77X96JUC5W4FDMusXeHXZX2r1Xd0jsX/bBy5Eesa6U95tM
 fA6rytG4=
X-Gm-Gg: AZFdTZe5p3yArSAEXVLSVM05TMlKzdOTwQ3C+iLSnqjfBNO1hdmUJJuEkZaXT6N91mV
 TCWzBkwoS3F5qoOD0Ebcu5ehFCSrMcD0ww6JhbPqjocuk56bOQuNGuYeevzdvXjh7A5wMdu/hbc
 n81G6Sa6p8tniqE8bUwxXLXh5+SWi/6TydHLYhvot2lfBInZy3wnbiEb+vJ5CwW8SNGpJ31Ssaj
 ofMqmmFh+mCyZ/SNd1g4OTZGFJXnLCirpROaEePTraRxtUV3pkA7IGC1dW8KurpzHTsvtOt+lwh
 BhbfYkddUWyXtO6nT2Kotul8bavcE2ysiJAEWsKNqRXODC6tkmsJG8AUHt8WGriOJWHE4aDGQOx
 kWr/PNDYB2okXZuKgcHMAhYy40cW6rutWXuh5SLD7qacNpKLsz7cWEnXB/VlM0wGmgxPCdiI69a
 /JpmU9lynLvlZ+NM/Zn2LbUO7lsZmmsxEl2ydUOUuJlYSJPlkEOkUldjSCbgN+GKS7dZH/+9EON
 qI2KFV4rdKyNVwwkI8rKw+EIm6TlMgDvSEN6BD48fkBBevVnamnztQ7ySNipFWL+XNRCbrgQXgf
 prRi0leqdkJiq15mMeD5O2M9BVr28E8=
X-Received: by 2002:a05:600c:37cd:b0:4bb:5e8c:13bc with SMTP id
 5b1f17b1804b1-4bbeb89471bmr39755145e9.7.1796389423897; 
 Fri, 04 Dec 2026 05:03:43 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm156327945e9.10.2026.12.04.05.03.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:43 -0800 (PST)
To: buildroot@buildroot.org,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:40 +0100
Message-ID: <20261204130342.1526637-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127150716.2258686-1-chakrabortyshubham66@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: merge duplicate Shubham
 Chakraborty entries
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Commit 8ddf1d864770 ("package/zstd: add pzstd support") accidentally
> appended a second Shubham Chakraborty block with package/zstd/ at the
> end of the file instead of placing it in the existing block.
> 
> Move package/zstd/ into the existing Shubham Chakraborty entry in
> alphabetical order and drop the duplicate trailing block.
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Applied to 2026.08.x. Thanks

> ---
>  DEVELOPERS | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 59fad7f26b..f4b5ae5fad 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -3128,6 +3128,7 @@ F:	package/pv/
>  F:	package/screenfetch/
>  F:	package/unrar/
>  F:	package/xterm/
> +F:	package/zstd/
>  
>  N:	Simon Dawson <spdawson@gmail.com>
>  F:	boot/at91bootstrap3/
> @@ -3690,6 +3691,3 @@ F:	package/tinc/
>  F:	support/testing/tests/package/test_libusb_compat.py
>  F:	support/testing/tests/package/test_libusb_compat/
>  F:	support/testing/tests/package/test_quazip.py
> -
> -N:	Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> -F:	package/zstd/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
