Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A838606A322
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Hiv7P5JE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F1F94064C;
	Sat, 26 Dec 2026 11:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h79WCYpsWUgy; Sat, 26 Dec 2026 11:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 334F140637
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798283427;
	b=BNvDeKVv0CoAbK042plVBp3dRUzt2XNXA6vN83/DdEQG6Y3YgAl/KSI6DqgSj7dqDJvv
	 7kz/6Qj4gymZPpY2U9xr8QNwjSaewSmIvrkAzMqqOb6mfJq+QbsvOgOyxMk64QDCP9+/i
	 9Skf/AAwAmu9/nQUzaGNDSuPX3Kbmpt6x1X1g5ULtn2MVQV5ABeH8+u/o/gjJr3i8+eJG
	 jgB0xf8Lrxd4vGmifEx3RKkX0Tk5v0zU2tPpSiiM1VAG91Bz7/kPAnENd+B5WkDt0oEM9
	 esEi9qcRKi+GSK6TSmbWT7mTQ43X/OvpjbFPNXyzaZaEd0cI1Xxl5wBXlAYYtgP375w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798283427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LsDDhNHIZh1sOwbyByKU+pnhUs8DEkmMcqvsI0saYVE=;
	b=OtYVO188DrhJD3wW0q/GIm2Biw9dzejurBtCxoiM5Qph0eNL/XvuQeqpRzWW6rb95oNJ
	 3sVoWg4h4V7NJgF0ZA0slG7X5cj8neT7fpwz4T866tOzF9fqhJwC8NjIeDit5XD39dCZ2
	 3GQW8ArG+DLibDVdyQWUgZS1CWALbymiQUqK/fgqhoGB+au1vd9p8ru8wMb+wkCyhf/U2
	 mOJcjRbg1aqVFPUnlJNbVOTRnQ3WOH+cSNQYomr8sqNP0n9Kv176Xu9XlX0H4V6MmQect
	 Wmsv/eEiFOJ4pllO+uvIBTJs055B35FpZsDR5bmZ1SBNdIPk2m2gkHCvgJGn0BjXkiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798283427;
	bh=LsDDhNHIZh1sOwbyByKU+pnhUs8DEkmMcqvsI0saYVE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Hiv7P5JExBG26nOdjKPdsIEdBjQNqG3K6Kf7J+burrNF93pQIX5Ry29CWO/A/abpL
	 rjOt6ZjFBnS4nISNlqPIE/jZt45a/gnTTWebZXEyXy0cb+L0vQcQs7V31lw4ajM1XY
	 EEjMe5hfsPboPCwArEk3srxLoKBeXgWQFJkADVelgvWK/lKJoAZyTA8J07h9mwrx1Q
	 nMEicTn9Pvbz3mIqw7LvJ7ZbMS+GhSy8RZEFiflfNQM7HOvtrNdkTVcMgWaITPwpH6
	 IK24XxrgeKf20tKY+rFFhniuj/KiadAFL/875tlo4ovvkmA6uFq0/Ah0/bUuHPaoH1
	 9UeLg0uVFMY9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 334F140637;
	Sat, 26 Dec 2026 11:10:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 43FE82FE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 29D3D400E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P5apWaWzbz75 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1732A40048
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1732A40048
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D36561A1C09
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A19EB608A6;
 Sat, 26 Dec 2026 11:10:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D17E611550051; Sat, 26 Dec 2026 12:10:21 +0100 (CET)
Date: Sat, 26 Dec 2026 12:10:20 +0100
To: Jean-Paul Etienne <fractalclone@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay-gcc-pNEr4cqgA@windsurf>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 1/3] package/rockchip-rkdeveloptool: new
 host package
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:34:00PM +0100, Jean-Paul Etienne wrote:
> rkdeveloptool is an open-source command-line tool
> used to communicate with Rockchip devices over USB
> for flashing firmware, reading and writing flash storage
> and debugging.
> 
> Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
> 

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
