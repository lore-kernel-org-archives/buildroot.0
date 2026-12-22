Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37E9606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 20:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=io5IbD+y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96174407F8;
	Tue, 22 Dec 2026 20:50:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HuIp9y54jl2t; Tue, 22 Dec 2026 20:50:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 62E6140619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797972654;
	b=ZwLE8oWVYqOhtqDLEoMAEndc1fzmfCHlYaxKSrKCYZLe25Ym+Gt0Xq16P4v88EAGiXkF
	 MXbRG6Cp/oxJLTPWNKxNJy7oLm26QxlG3WMoLMxmJyYz764Ev/eaJ7VVzDakqe5cEiQ0R
	 wth8UDdN9TdISR5mX2Gdzb40CGeoauUcVAR9nF39SAJ4KsS9GDUXkrw93+FHTdbGy5jAs
	 3/WrbZnEzs2uAlyKJrjMhlOwCr5jA9nqO7FaeILHxT17NUS+tqRvDh/NLt07nPgWOCb+R
	 V6/Rfu9w+JtDnZQY9SeI89LgIfBbPwUatwmPH5KEJ3UUHbIRiayqwH+yv4GDIWz5sSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=O33gscEo5A8uFbKCba9Vk990/ptizy90vy3k80ZkA2Y=;
	b=MrL4ZVmPp9PcbSIENt7mk5k6x/e+e/37GTH2EEkobN6yT2HBGXi7PTltWuAYjzpTV/sh
	 q76ikvqz4dYhT6TKjqRdMGL50c9xKE+y5piBWvlXrrbVpW6QIh5M1sJ3I+uMjyPTP7VW5
	 bCyID9csdvDd6QigfJTebt2yWrlKTqKWokdX+ZALNRe1yLHeyhnbm6cCWdm1lp0vYNoJQ
	 HaVUMUL1q4wD+Gsr14b0B4veMyMNi+/bndoZ7VLL0jGcz6YyCPkpT0ROs//AJ7uGTN3Z0
	 cZ2dp3vEXlmn+7Rj29QFIs0DiWgQ0HTyEKMw6Fzu1LbDZrP0mVEq8hWeYkiUMOaqkbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797972654;
	bh=O33gscEo5A8uFbKCba9Vk990/ptizy90vy3k80ZkA2Y=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=io5IbD+yZV9FIbyvfv8ohOfYEsFTA4iLO3G0zdqSVMHPGL4YJ2E0LI2Bq+sSQ/bc7
	 8CkvPch7Kgcg5kbjqVDtsLJ2jjLb+ErzdlOXyT/NnYhkQ2I8Ixq95mzPnp7/UaDk14
	 73LsHWSwErp+xJEYrdaOYcNspy3T+3FduHt7QnkRzlFRLec1gnpZTXpAmlhYP5Q7my
	 lVpo98cSZYMqXz786hzlAte6Q2oE3NpYbOpGsHP6i+HDVAqPQaMZoXnPtSqPE6BHds
	 RrqLzrT77WSgbyDdFHPUVA/UCQ+hhmXkOfxHUhpNj2UjFyokOLuj/njXVa8gVDRxlo
	 XzqNJCrDOgoOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62E6140619;
	Tue, 22 Dec 2026 20:50:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B17DC75
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 20:50:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9730840098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 20:50:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gK05urQF6ERm for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 20:50:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B224B4008B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B224B4008B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 20:50:49 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 6797613F879;
 Tue, 22 Dec 2026 21:50:45 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 22 Dec 2026 21:50:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:50:45 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261221222336.26866-1-pepe.schlehofer@gmail.com>
References: <20261221222336.26866-1-pepe.schlehofer@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <7751b2c81ce338a95745b60623015b8d@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] configs/cznic_turris_omnia: new
 defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/2026 23:23, Josef Schlehofer wrote:
> Add support for the Turris Omnia, an open-source router by CZ.NIC
> built around the Marvell Armada 385 SoC.
> 
> The defconfig builds no bootloader. The board keeps U-Boot and a
> rescue system in its SPI NOR flash, and the image is booted by that
> U-Boot through distro boot and extlinux.conf. The image is meant for
> a USB flash drive or an mSATA SSD, so Turris OS on the internal eMMC
> stays untouched.
> 
> The kernel uses mvebu_v7_defconfig with a fragment for the Ethernet
> switch and bridging, the I2C multiplexer and the board microcontroller,
> which also drives the front LEDs. HW_RANDOM is built in because the
> random number generator in the microcontroller depends on it.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
