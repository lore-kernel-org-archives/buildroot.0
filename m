Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F9E606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mcfT1Xob;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OXEiOrRx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 625B940AA6;
	Sat, 26 Dec 2026 14:06:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PHQFfVmG-fJG; Sat, 26 Dec 2026 14:06:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7BDAC40A74
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293993;
	b=XbFf8dvxIWZrnufuq9cNQ44EtaX+ANYHxPtLPoyQqQf6V0xmFwIH4g4LarH3QNfQV14J
	 9205GcYFG6AWfo1/IGMDx+kzJrd4OxGQ0nok/wkojynE5aFhOoVE94VefngVu+8hkbK87
	 ZKMeFBN6MILNRZ51ykMxcRSxr/DC4Sl3FteMIbo2/fizxCr8hXO4mqkilChAyCQ3jQufz
	 gSRvBVwvOqpw2ciMd+x2LrcoY5dncXZZzEYoDiNqvt9fjwr6vCwatOhvu3AfO5WrYopPJ
	 eYzzhaVWbqAwMVQWRYeI3d3hQXuH9yUpLf0Az47IJuoqkD5EXHr/TgNssFSOGs34EIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CzhAP7sRmWBq0NZRGCAwMfO/tSZC5q6MW4IRYrv+CHI=;
	b=Awk1p04iIIuiAIUe64Wr9TFiATNW/hDvxt3+QbGmZ3bSAHCeWLwiNBt39YNFnqFswRjJ
	 9CQ9gq9u+3P5cDfgb3qHOmSggecrwOFKqB1ZkZbbW5CSrpwr6wgwxOy9Gg2yG7g+xNulh
	 y9bA0Y4jSav9u54fMT9oSoq9KrHlvLh29/UJZFuu9rrHL3gPbQHDl9EFd7E54e24HN2Uf
	 eepXIrXW6sbyAtnw0cmq7oI0mAcg4aRtCTwomPaObpPo5Migs1+SYfjO/shjHv8XLt3gc
	 jKcR07kCugkeXJk0lu9XWwoTxejGF4LIfm1azVEDDKQeNwtIsfVK8ZLwondq5aBgWEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293993;
	bh=CzhAP7sRmWBq0NZRGCAwMfO/tSZC5q6MW4IRYrv+CHI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mcfT1XobAsvmZ0u28/f6Zeo/DOI7XwUteqkD7sxT0YEiO5nzommaf330YYRP9dwL9
	 uaSaqQeuwt37U7/I2MLsLHQqOBStgnGQ4rlvz8ouIgMHSs+IevyvB13W6+iAE2oBFC
	 DFzHBmHUpSZRIa1FSi6rTuM6YnI6pLb/rHysgjeZEEGe+djWmIFtKONSYEbFMM74W+
	 wuGoHoEh/085TqgoztvozW1/FVtCsFvEQ3seeLuWFNKgUjRd7OMOPe0YAJ1KeR38iI
	 /SMJ4ekw44K2OAfuIjxK11GW/2r2pngTyyHTrX3sz1l7D5H0KnlTqaSUFvJae7aNZi
	 Dllnimdl6mXjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BDAC40A74;
	Sat, 26 Dec 2026 14:06:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B8DA1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 00AB080F38
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5MMMWwLtfekJ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2FBC980F1B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OXEiOrRx
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2FBC980F1B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:30 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPkx7WkVct6mhSPlxIJXP; Sat, 26 Dec 2026 15:06:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293989; bh=kns7XClTozo5VyvXsiAXF9jqRIyvweRzJbKnKXKpECI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OXEiOrRxeilRRvoKvWGCXSwFSNEJLyOuz0x7XFhIuNOtrOqONFc/S31BAVkjliJeh
 SF/7QcPesE1qdmFWU/z9X3uVt8hlUG+MEsuSuzf0a/Wsh4DLSX70dsr1Xf++K/+zEk
 6n6Dg+cgGg57cCoo0c2o6B2x7VjBfT/ovLjDengFUBFnm254MVmmIfcFug6ZlUEnzP
 HlFNBya/oruBEz1bG0HyBxnBevIoYKxy4Fe3RntizuO61BS2y/SnCvm9Mz/OWOBXQx
 fmhh/76cz8KSoyWXt+ZVjasmpTZPBkywotCU2trC6hXpWa70l7hkOTa4rfW9wfskwF
 p2FfNk7MANXqQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ckhardin@gmail.com
Cc: buildroot@buildroot.org, etienne.carriere@foss.st.com
In-Reply-To: <20261028213730.3132-1-ckhardin@gmail.com>
References: <20261028213730.3132-1-ckhardin@gmail.com>
Date: Sat, 26 Dec 2026 15:06:29 +0100
Message-ID: <179829398978.3112765.14031654876909951276@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKl+mfGalm1+mhoI2DhNXm0sKv4PFNHdup6esdXjrHcRcNw36DTOnrFfwMPX5XJGGkrpY2MVcgymNFnWUWKPhaSQC/epOl7TIMoXJOfh8j/r0Wg0qAVP
 77TKbGzT45QgXiDYsypjWrO2WDv82yV/joBlg0F1IuWWqjTJ3o1ZGtluXrIjnb/pCQ26YCTF0IAs8dDaVxQzNfYHc8AIcv7SyozxD/Hb+lPHenbwsMRW5sXd
 3OwAmUNAtBRwAdvBk1HeALiSaSB9G4gDxSanDbDihwO9K/ttOfZtecOoFk/OoNzZPpPOPuvEueFcVuJ4Agjp3A==
Subject: Re: [Buildroot] [PATCH 1/1] boot/optee-os: add suppot to build with
 the ftpm application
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Charles,

> +OPTEE_OS_EXTRA_DOWNLOADS += $(OPTEE_OS_FTPM_SITE)/$(OPTEE_OS_FTPM_SOURCE)

With fTPM enabled I see both extra archives in the download list. The
license fields still say BSD-2-Clause and LICENSE from OP-TEE OS. How
will legal-info collect the license texts for optee_ftpm and
ms-tpm-20-ref? I would also cover the override case, where the normal
extraction hook doesn't run. I checked the variable expansion only.

The two help lines also exceed the checker limit. This wording passed.

    	  Embed the fTPM TA in tee.bin for use before tee-supplicant
    	  runs, for example during U-Boot verified boot or Linux IMA
    	  startup.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
