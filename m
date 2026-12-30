Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B9A606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KgZjoGfj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2491606CA;
	Wed, 30 Dec 2026 09:43:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y4csJkIq0tPb; Wed, 30 Dec 2026 09:43:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BD45A606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798623828;
	b=grM79l1CN/8LG+0eIvXOh3x2cFlm1RBvRjp8fe2TV+o78ZuJyTa1CoeeszV9YBYWoL+n
	 LgTJLmW2I2ISc6Nb2+ga8FEJ2jgF6VmqwiZ8lSMGY4y9Ed+TYvf/do1jgQciojW1CfEAQ
	 ZgAsyTq3v2lqTXOV3Rb9hbf1bB1yCe/s4Fm91QeXPUIN194r+fZPkBrbakKvJAALdKRT+
	 FntNdW6dd3mRIQTYvquaOa5CiuZB6Ny8are9WsTN9xgFY/Y8EEhJeTbLaYGjITsBnVV2B
	 QRx6WTUMbP+SWv8XUQYJTwI+srPUHkBz6xyDOLWDCwJLHNSFpJNbG6cflA1e8xguVMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798623828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mp8+nVuxq8hojn53z6V2+c2dHddr6YXsfSZXyh2JabQ=;
	b=eLNx4pE5ZEwiYzPC2DSZH3S2Uoc8sH3Vrdj7T+JS5RqbAZoiG1A5iy3ajHlm7BYaJawH
	 sgEguVmLJzWCppKkZzbcPeOGi2W/zP1oMTitW05ajLWXBT9EYzpQGgVmURLVLbZCM4+sB
	 dbOoy9IWp7QomYZEpjqQ2nQA91fzB701xGYOjH05SrUfhKjRTdJCRPO/4C2mHWsvzZPtc
	 nQ9eMgNuEXpnX55XdjJbfcDIilr3Sq+WMj1FM+vTsT1odLqk0rlCd/3RS5AdwT6aIDhqn
	 9yCNcf3dODdrxq5UCM9OiCENy7+oIqFQGAAXKo3ogNUW0QCrkscAlJ5pAYhU5zen1FQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798623828;
	bh=mp8+nVuxq8hojn53z6V2+c2dHddr6YXsfSZXyh2JabQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KgZjoGfjpMTIisz1OFIcY+fNvLc6gUGTZsCaZGqnrQ9+zJmruTYO3HupZZ7CVwyjX
	 mit3rmUaQb/8tCzqtBqMhDSg2fEguoQRfZF0h9u7B91FS+e9zOwIOr7CUSU1M3JiHI
	 0kUzmYLXboBFtxgEh8OgVkchbjt+OfcXZ/LvLSKJoiZXYjAtu8qv3wZAztv6d1Lob1
	 Uo4svntFmxMJa7R6DcIMmLsFcJYHswyRuO7NiPQNiYyroLTt5JHufFWVt1aM+6BSZR
	 vWG58aqF6eUJqXFN23XDxGDZeGbZOV2vQ0NMbLEp/kzdep6zVhRWrvxQ2OdRQxnfPM
	 MKuzIUigW4s4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD45A606A6;
	Wed, 30 Dec 2026 09:43:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D02F03F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:43:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B67B080881
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gPJREjDW1P14 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D80008083D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D80008083D
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:43:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8CA9BC21C13;
 Wed, 30 Dec 2026 09:43:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C9D4604C9;
 Wed, 30 Dec 2026 09:43:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D6D8C1155006C; Wed, 30 Dec 2026 10:43:39 +0100 (CET)
Date: Wed, 30 Dec 2026 10:43:38 +0100
To: =?utf-8?Q?L=C3=A9o?= DENIEUL <leo.denieul.yoshino@gmail.com>
Cc: buildroot@buildroot.org, Vladimir Oltean <olteanv@gmail.com>, 
 Maxime Leroy <maxime@leroys.fr>, Vincent Jardin <vjardin@free.fr>
Message-ID: <azTR1HYDegH3dIFd@windsurf>
References: <auIW8EW-9Qo0NFXv@skbuf>
 <auyinlA6m22X6x6P@leo-ThinkPad-P16s-Gen-4-AMD>
 <ay60shw_bS-JVwlk@windsurf>
 <CANMZqkfQCzoGWkgS7xbVnvoyAOOD2Sr+DyFYp56Oc2V8ybAJhA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CANMZqkfQCzoGWkgS7xbVnvoyAOOD2Sr+DyFYp56Oc2V8ybAJhA@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v8 2/2] configs/lx2160a-rdb: new defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 08:58:52AM +0100, L=E9o DENIEUL wrote:
>  - rename the directory to board/freescale/lx2160ardb-upstream/, and the
>    defconfig to match;

Yes for this.

>  - migrate both defconfigs to the Bootlin external toolchain.

But no for this one. For NXP platforms, we more or less already have
the convention that defconfigs that start with freescale_ use the
vendor BSP components, while the ones not starting with freescale_ use
upstream BSP components.

freescale_imx91frdm_defconfig vs imx91frdm_defconfig for example.

Probably we should change this to imx91frdm_defconfig and
imx91frdm_upstream_defconfig (as it would be more obvious, or even
imx91frdm_vendor_defconfig vs imx91frdm_upstream_defconfig), but I
would consider it a separate conversation.

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
