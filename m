Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D433F606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NfeC7bBB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7BCA80A55;
	Fri, 25 Dec 2026 15:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FBnqMzcLcVEW; Fri, 25 Dec 2026 15:20:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C7BFD80C3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212054;
	b=Ztftb35O5ey5Vucq4VkMG5YW41/7gmjUlit+EPVvjYvi8vkCzL49+7+Ux1aZiKSkemFG
	 MD9KYSlJdfNIp6jBt2YemfCtRIAVJ+avjPPuCDBSwuRwIxJKUSNaiHm2sDZlqR1kdng0u
	 4/3rZrAC8o+KM3AFRQBfJK9tyzsGzEwEi0dhZPXMHH/wmZuqxpp3fYo1x1BLuWWgqbe2h
	 RX3fS1IVAFXnHqqq/DXWvJ98J5sv31ze2jZjYyrobVzl5aMrTx6zx2yvw84FeNLv4fZoX
	 /0DCG2Ou+YJbBh5u+TNedPd9hIxIV/uITP+a8qcrD90KIO0qVZ/FUUcc3ZPWOfyMK4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VNySmYM5UA7ercx6aTJGMk8Gi0NsLbrNFEj1oCtpshk=;
	b=enBdjVmj6gMBNLwgA8VJkL2VskIMVCkvrMSjPkizv4bj3SzVyh84oYrUrmkF7591uarJ
	 ins1OeTmRs5+l9Cna8E+RcmbB+/BuhVjCi7fPc9az9JXe5OBCajzIj3mnA+Gw2faymvxq
	 peKvkU8t/0T2zpTjUFpi6lv5MmVVw+Zq4f4NXlQbLjQm9GvrFnJgsKn5l/w+5wy+5DpzD
	 RA8Ub8l8bGDXQvcreVBLammHMdFMgV0E5de6dODbOeqOsgu7CwLgZw5bcXGVwOO4flYbo
	 UEYOw1sCMuJpRihJ8cyDO/MWRsyrTnHDEYOAm5Ksc86fmTBVQ+SlZWE3KpMmSfXDC9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798212054;
	bh=VNySmYM5UA7ercx6aTJGMk8Gi0NsLbrNFEj1oCtpshk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NfeC7bBBiWWsJ2BxydspaUQko/PeYBLI3jgyimY8tutZzXcihBeV4lrMNgkrAozbZ
	 ARnibseO6v33Nt4qBUR5tdSnZwqBDJ+pXBFyJ6VE64uwk2oVcix0S4h/lHjgdxQej5
	 bpB5Wo0pW2Umh0xlN7YeiEgOf3NVfDKkgUI9likqQKbcLgaVuoKrM0stB1N/S6iUFL
	 g5l4m1LvWlHNEmZg6Evffh4JcDg/JHD2/CBIGpxr9pqm2J4el8MslM7jIhx7/Uyt+T
	 h+QkxFzmWa4SepzTocucmeGGGTczduUAaakV0Np7hMYBYmAhMP2NoeF4o1s7TQsDJ0
	 c61rZdFxV3uiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7BFD80C3D;
	Fri, 25 Dec 2026 15:20:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1772D6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:20:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 11D9180C3D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01d0rn-jEKYM for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2B43680A55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2B43680A55
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:20:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 14AB41A1C0B;
 Fri, 25 Dec 2026 15:20:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C92B3602EC;
 Fri, 25 Dec 2026 15:20:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8640211550051; Fri, 25 Dec 2026 16:20:48 +0100 (CET)
Date: Fri, 25 Dec 2026 16:20:47 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Thomas Perale <thomas.perale@mind.be>
Message-ID: <ay6JRHAVsEekpcex@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-7-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-7-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 07/10] package/asterisk: preserve the host
 menuselect binary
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 11:20:41AM +0100, Giulio Benetti wrote:
> Asterisk's configure can reconfigure menuselect, updating autoconfig.h.

What does "reconfigure menuselect" actually mean? This feels like AI
slop. Should this be "Asterisk's configure step can rebuild
menuselect" ? Not sure what the "updating autoconfig.h" means.

> This triggers a rebuild with the target compiler. Even on x86-64 the
> resulting tool fails to load libxml2.so.16 because it lacks the host
> library search path.

This last sentence is useless. If a tool is executed on the host, it
should in all cases be built with the host compiler. The fact that
sometimes host CPU == target CPU and that perhaps a binary built with
the target compiler might work on the host is irrelevant;

>  # Asterisk wants to run its menuselect tool (a highly tweaked derivative of
>  # kconfig), but builds it using the target tools. So we build it in the host
> -# variant (see below), and copy the full build tree of menuselect.
> +# variant (see below). Copy it after configure, which can regenerate
> +# menuselect/autoconfig.h and trigger a rebuild with the target tools.
>  define ASTERISK_COPY_MENUSELECT
>  	rm -rf $(@D)/menuselect
>  	cp -a $(HOST_ASTERISK_DIR)/menuselect $(@D)/menuselect
>  endef
> -ASTERISK_PRE_CONFIGURE_HOOKS += ASTERISK_COPY_MENUSELECT
> +ASTERISK_POST_CONFIGURE_HOOKS += ASTERISK_COPY_MENUSELECT

But when does menuselect gets used? I thought it was _used_ during the
configure step, which would explain why a pre-configure hook was
needed.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
