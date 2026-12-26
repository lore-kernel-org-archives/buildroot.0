Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1579C606A331
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 19:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ApiXydh4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz1wPVS1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 813D680B97;
	Sat, 26 Dec 2026 19:29:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cGAJ_D2lplei; Sat, 26 Dec 2026 19:29:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6E5EE80B49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798313389;
	b=W8hnqIar07ggpw4ECRdyHGW9a1s2sTBtsDsdkDdnmdie/j8WfYIjXvQ0mcwx1BAOfdFf
	 Fk+S6RBHdqh1KeU4CeRl0Ovtdv3o8sDyaWYQLI4dyEJkPNYeyfe1Y8E9wmDpcy2i3YVUk
	 44gJ04uz9MJpqfjnknqPt6FswAgV0ux+Fsl0AUBHsrWIWxQ5Xb9is/O/GSHqzB+XGfB6I
	 xVNix06vFqoGzrB/Y/0xxmbX4l4jSqzu4pbdYdlT2h05fTvypoA+HFmT4mdieaT4+2K0e
	 fponF19/fnBjZu9Pc4+Q0GMUuD1dNpgFOU5AKY4W7TFfPSdo8WIlEPpqtNDClspxaOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798313389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ul1lprwUeqmoAGpEHCHaEjb2mLTFYQjBkwnyQ9F24G4=;
	b=CTW4jsHxvlKWgr3nCdyNw8YUILzcNM1LJ63/7JixMP3OvnECJs9ZRDVdMFBkBq15wNh4
	 NFVfo8VGxy7KZKb7UxmorFJcWYEcEByM57Mf2mLhDip0PcK+Y/vTRaJgULnd4eEdPiHpd
	 deNMURyS0tlrgko7iD7rvCQppe4NzALepb4zRN2sfBuM5Fl3RTwLrg/pi7P0IEgnLHZNx
	 vEPx5reumw7YxbIaavOTrmWCXKVLcIf0uFMi5w/nFnrzE/zk3RwXhkRKLPIL7BOg5nvtt
	 Dk3bPk88MMxqYGwAjk+5YS6Wk0pQKjec2KLS6wLV1A0WMrLLtmezEHb1tsRqDVE51LA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798313389;
	bh=ul1lprwUeqmoAGpEHCHaEjb2mLTFYQjBkwnyQ9F24G4=;
	h=Date:From:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ApiXydh4jI786ynHTrYW8v6fu46f6F4AWUJJe+hvcvLpqa5OhdF03xpC2UfTC73sF
	 roOjxZk2TBts0nH4a64eKpRIXXF6edWzqHGz5Xe/oBrD3oKmwI4irgpBwWQyU3CsUN
	 Z/BNAnw45AFiY/JHNMrEszoM6qvcmPA9yAAkM0al8IhEMHsiz7VYsAQ7j0uj2DAGJP
	 odQkPaJ0xXQE1BVCyMTVKvBc/xmf02pAtWqDljqztAzrHu406nuO+vGbPzT2LoBS3m
	 41UZ7UY2wsNClsxNzwl2QXeR7NnF6GPBtLk0ofUVk/mdJPaXMOKHVJK2gd+JQIuX7U
	 pYoJTvruL61Ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E5EE80B49;
	Sat, 26 Dec 2026 19:29:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3CB5D1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:29:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E5559405DE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:29:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FMxoEWD9A2nl for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 19:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 08B2040562
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22c; helo=mail-lj1-x22c.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Vz1wPVS1
Received: from mail-lj1-x22c.google.com (mail-lj1-x22c.google.com
 [IPv6:2a00:1450:4864:20::22c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 08B2040562
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:29:47 +0000 (UTC)
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-3c574cc21ffso12168171fa.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798313385; x=1798918185; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qngjGpjCocOsV4Obamp06nnUu4X1TN2mdYzBemoRSZA=;
 b=Vz1wPVS1OnOIrlmYN/tRjU7xnVQ+uZwSr2Sg9VeSwsglcTIxBq3ul3id7s9LOiGVpK
 WoiJ3ZcdPK3L+TSE9qWoypwyfcHTGiD7WqvM4B2FGKp6DI3rsgu7ozh/amqAUL0yE+u0
 EPwb9opd5CGkWb28dCEGrJ2DEBSxDIKVtVxpimr/xpwaZs4QypewsrLuMurqpqnAw5Ei
 PQWcH+2WS4jcoYug4/05lwefeOxJsIb+nydn5kWYSj/bOf5CM/grjEwpXmTV8/Wjw1zu
 LPC+IYwpHzZf5iPaoUSvNCwbIqUjOmw9EFcGhlA8fuBKxV/dwbJIKFyMVGk+NLIzD7yV
 40ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798313385; x=1798918185;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qngjGpjCocOsV4Obamp06nnUu4X1TN2mdYzBemoRSZA=;
 b=0kj/bDLAFQM+YhgzgLZUK3/bkGwcRX9i53HilUM4H7/78oF99l4xHeEktN3CqBzDRZ
 JtyIb+ayON1QxyUdVQp3BsdxkheqYp2D8dOSXyswIVNQ50lYsMarSh55Jvk2IK8X9K8A
 4/H6rfLsWSi/cGyLMfWPM10xBhLfZanqXb+k4yUiPdsX8vrVS/nLOkvHpHc4FFiplo2w
 ZoyjuWNa1ohEAuiXr7xFaocOLAKe98gPYST2NKn1r6vzLjir2g9RUfqEqbqzQn7DvhFk
 af4Xfyrv20kvdVMziV3Krf8SIugKIRg0ree3C2HFt/8BNfCeRXgY8w5ZOFxQQNAm6pSU
 gxtA==
X-Gm-Message-State: AB4q+uEbBSu3mcxhgKKNFBAsakdMOIyyR6+vql771gDnz/B9gILmGPms
 cwgIy3TUAxW1NraBrkE03fF0sTF5OwASRIQJVVstJc3+Pz9aX6PemZLv
X-Gm-Gg: AZFdTZcHJFCEUxJ5/LDULphBGWqzznbpc+EIs0ZTrhjAq2sHairh36gNf6XPerSG6K6
 CV4ZRyvwObpzJl5uoXlMCHCjyTpdquIjHspvOAYtxCL260uyuFpmfGOn/cseNIZJ0DkNeE5deGf
 CDabyU8JfbEaA7Fc1fHiLF6glptflxHcNIK2HznRJ0U6K3fZCNX2OYsmmg+hmc7Gd2bKuG64NZe
 Qy9w3o1CZ0xMVrCymuhR7dSOSKiRnMQK2ohdmL1ff8amEXQK4NLMFnuPxvbZi7klA7ODNq4N4Eo
 gWNDqb1wOorERne6zxzME+BE2/SdavxNeMUkseKRMJD7IFXK0wyRNskvXQAnJhJDkn32vqhwpIS
 5Q2ZfMWWonC0JysB5WGD7vJyi2VCdJjBKXlWRdqGJb2Kptxqnnbxg+xlo/0EqebhURwDYGMZ5N9
 NrfYcFHrw2stOK4A5JDPMdzL2nMsI1GIwuKzYQzAexdb08w1QFpzFo+4g5Sr1CqwtFIIrwnq9i/
 vBeuWA0EN03GNy24jKwiObUeWjrJR2zVkBdZSALSakcx72KH1hzDzpo6Z7yc+4Pl0p1DkkTtbcM
 q0uOt2dCaWotnC7TDrOWMYFg9vurrcRoeFywwQjvJZQMCrvYg7AarPlYGajJLjWDcA==
X-Received: by 2002:a05:6512:1319:b0:5c5:ddf1:3774 with SMTP id
 2adb3069b0e04-5c5ddf139f3mr1080070e87.65.1798313385260; 
 Sat, 26 Dec 2026 11:29:45 -0800 (PST)
Received: from curiosity ([5.188.167.245]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5ac4c5d91sm2476057e87.70.2026.12.26.11.29.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:29:44 -0800 (PST)
Date: Sat, 26 Dec 2026 22:29:41 +0300
From: Sergey Matyukevich <geomatsi@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azAVpWxunHss5PTI@curiosity>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
 <20261226182332.679010-12-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226182332.679010-12-angelo.compagnucci@gmail.com>
Subject: Re: [Buildroot] [PATCH v2 12/19] configs/orangepi_zero: use common
 Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>, Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 07:23:25PM +0100, Angelo Compagnucci wrote:
> Use the common Wi-Fi setup described in the manual: the board connects at
> boot, and the network is added with wpa_cli.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - none
> 
> Depends on:
>   - package/wpa_supplicant: let wpa_cli save the config
>   - system: add an option to set up Wi-Fi at boot
>   - docs/manual: document Wi-Fi support in defconfigs
> 
> Not run on the real board, a test is welcome.
 
Tested-by: Sergey Matyukevich <geomatsi@gmail.com>

Regards,
Sergey
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
