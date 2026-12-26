Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A28606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b03voniI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9741E80A96;
	Sat, 26 Dec 2026 11:37:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R3oPtxrRXoFA; Sat, 26 Dec 2026 11:37:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A7BEC80A54
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285035;
	b=f3V5sn/1zafCiSiyKMHWEaiVytH64vGuN0VyuG3u29ybqDWt8GvIHtYqJw69KcIX01pW
	 nbbAbTDzl2PyEyAcVl+FB47a3WFJ+mnI2yQpi3RlIDQom96uoI+59Q9pprJeHD1u8VgPQ
	 /NZxqgAhWPAneGNtwrUTozk6jDeS8AGhlOTkKrw0MBjsq8uFMB+z/ZTz3AlJSc3Ar14E3
	 kjXaNlzK7/pw86TWpn16JgZdSOnu3+m5jR+P+Kd836Ya+TOB6rg6ywOI3CKYlOM6G3QK9
	 ZEXRjQt3TjLxvvUHnVosXxTVz47opXJBkBfNNjD63YI6KUfmHH4tnBoeXntX9GFJYJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FWsNfAIXh7h13nmPdye0qYB7+fjguslxO25IBNwSciU=;
	b=n907Sm4TjSRqoKuf+x9avtcKc8SPtVJDgz9js6vY+WfhYCtN1wO8MkphyERewx5rCCm5
	 IkF3gjm75JeGhACVBV8WYVHgRFI8Cm8oozBSdPqEIbd49DrSlWCu9arVMNrlLggPkFq3u
	 W/HK7G1HyWWx6AipFEgQWaTBlDOHTqdONuY+HdBuTQp+iSxpfIshSAtHc9ZbUl/4ExLbI
	 ySWFEwqeGGY8Ce4ZHRsZsTU7Ye9NbW/cwwH18P9tBtVQtex/Pq2lljVs0vqVol9Kw23ld
	 5Msg4XV+1qb235U3G6NG1GSC/C5F+NXnNwm+SKErJ0pVdyeDmDEOdMwxu/6NZdSW1aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285035;
	bh=FWsNfAIXh7h13nmPdye0qYB7+fjguslxO25IBNwSciU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=b03voniIFPLum9PaotHolLlY5cJsRgana0Hf/r9kg1kIaNGNkkpo6pLkFnT3ywQzX
	 OpsmdajOL4oaMR9/yjwiQ2B/AYSYZ/FWIJLvplxAgZaa5kcKA5rwL7VFN/gpWqW37B
	 sXz48ZZu5hj0IrQ99eE9Lz56+H2OjZmXQfgU0VI0AuDUByfP2hAnC/JczTWLYqUSmL
	 cVXfCvF49cdMQ+Vzjh6MUhUwu2OnYNRsgKtnha/UPmH5HKOOCLD/ivhSoDPJGEQmJY
	 jZiQoUHPiNa5gf2FlHLAPxhc47V+CBINpJLjT9Vb+NidN9M+1T0Olt8aFOgifQCiEr
	 b7CDq0Cpg5fTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7BEC80A54;
	Sat, 26 Dec 2026 11:37:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 34FE822B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:37:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 198F480A54
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:37:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FnV5e8K3vE-r for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:37:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 415FC80733
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 415FC80733
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:37:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3FF974E41AB9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:37:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0EF9D608A6;
 Sat, 26 Dec 2026 11:37:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4DAD311550051; Sat, 26 Dec 2026 12:37:10 +0100 (CET)
Date: Sat, 26 Dec 2026 12:37:09 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org
Message-ID: <ay-mr1UVEZ5n5dBf@windsurf>
References: <MEUP300MB004551B2B72E7CFDBCA5E8FBB524A@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <MEUP300MB004551B2B72E7CFDBCA5E8FBB524A@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: add Fengwei Tan for gstreamer1
 packages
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Fengwei,

On Sat, Dec 26, 2026 at 03:03:19PM +0800, Fengwei Tan wrote:
> I am willing to help maintain the gstreamer1 package family.
> 
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
> ---
>  DEVELOPERS | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 01880d8b29..591eec1db7 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -1151,6 +1151,16 @@ F:	package/python-pymodbus/
>  
>  N:	Fengwei Tan <tfx2001@outlook.com>
>  F:	package/btop/
> +F:	package/gstreamer1/gst1-devtools/
> +F:	package/gstreamer1/gst1-libav/
> +F:	package/gstreamer1/gst1-plugins-bad/
> +F:	package/gstreamer1/gst1-plugins-base/
> +F:	package/gstreamer1/gst1-plugins-good/
> +F:	package/gstreamer1/gst1-plugins-ugly/
> +F:	package/gstreamer1/gst1-python/
> +F:	package/gstreamer1/gst1-rtsp-server/
> +F:	package/gstreamer1/gstreamer1/
> +F:	package/gstreamer1/gstreamer1-editing-services/

Any reason to not use just:

F:  package/gstreamer1/

Is it because some of the packages in package/gstreamer1/ you're not
interested in maintaining, or because you didn't know that using
package/gstreamer1/ was possible?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
