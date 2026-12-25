Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5E1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G6jfex2m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A84784074A;
	Fri, 25 Dec 2026 13:59:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XRz9VgHkWVZq; Fri, 25 Dec 2026 13:59:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CDB2A40707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207182;
	b=aRAM+I1DkZVO/NoDkoInaJe/CLVp5J1OhPxie6b7BiG5nbpkKxMyTzlRuwe6V0FuFAia
	 tXXriE4BmaVrW8FTp7BS2E72WjaoR/izn0j0RMbTArtlof5asfDPVPdYQJ8FOQALwdPey
	 hLxQYBuJ8HH3w8ektHrLTSkTbNZZ0S67kqgszoc2hSR4K50fNfhpyIOzE3ZoFrpfcVj06
	 uDrf1DlNXtJc/TlPnJagDd/9OMBTtUiV+j8f9rptSAJP51KzF0+tK5SlRWc7ZvZgx7yuC
	 VaQhwEOqX/eZurWeI6hvqoKFdceWbsP3O4YHV29gIu4YSRLnXWxOqvbt2aerYAVYrng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207182;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5jqZEw0NaAZyTA03ApxERPbjjR1ZzU7g4hU8TulY3rY=;
	b=LRRbec/IZNHRX/pK8LEN3cGVZtpFE3/9TP/NeE1RkK6E8KucJDVzZ3gjHsuR6Xw2GWOS
	 gGCydIAYTXgAs6lxgHCgibyjQ7mgqMGoauuSdg/X6Gq9q9zzCM5LRiQxLg7Gl011+uSIA
	 bArtdJpZVy4t1wbeXUy8JpAtMm8622wfGudtIrnpTRWZ4t3HBEZZMCXikN9MhD2VmHGVa
	 qXNj9Vz6D0niL75QL9XY2N5tv1LMPESZrCtz5QKjcMCENMnU9aTbJRuHSDsmsuNpNCdlp
	 QAxZOfHUIZ3yv/LMCe+rL5bnCTUZFQjn168z35n4I1ig0Oun74Uzr872+NSuZZOdc7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207182;
	bh=5jqZEw0NaAZyTA03ApxERPbjjR1ZzU7g4hU8TulY3rY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G6jfex2m6wv0OjfA40v8NOH4/rpRlIghsMv2BIRyg+qoReJJg0+UVLpCpEcfhJPB2
	 WhtpJiU+ujXXxRt7TGwZ1CYTz725YzAvoIAC9mnRZNTKUgrBUsEw9XqLFo+dEnumBc
	 bEZJZdmPtnkhuQsNcNGGOW/dEGHrq426K8DgV54XxoT6LO2yc+/uPP/0/FMdiCcyCe
	 Ouq2p4xqA7gwHyx/HQVD/bxGdbNOwwq6X7tZCsA/a1agVdL0cThsNwrewDVlc9zUvD
	 IWAOJvSUmb8nq4OCK9c8GZgYxL0K6Wpd6bQQ8B30/haWA8SsbcwpsTdpQVG96AS6LM
	 EvC8BpYiYG6UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDB2A40707;
	Fri, 25 Dec 2026 13:59:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 352A5266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2756A605D6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zzE7vxvuvrsd for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:59:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4ADF2605CF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4ADF2605CF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 65CAFC0D633
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4C637602EC;
 Fri, 25 Dec 2026 13:59:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8A26C11550051; Fri, 25 Dec 2026 14:59:37 +0100 (CET)
Date: Fri, 25 Dec 2026 14:59:37 +0100
To: Sergey Matyukevich <geomatsi@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay52uxTmJdvmcQcc@windsurf>
References: <20261224195833.1740508-1-geomatsi@gmail.com>
 <20261224195833.1740508-3-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224195833.1740508-3-geomatsi@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/4] configs/linksprite_pcduino: update bsp
 versions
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

On Thu, Dec 24, 2026 at 10:57:57PM +0300, Sergey Matyukevich wrote:
> Switch to the new Linux LTS v7.3 and to U-Boot 2026.10.
> Switch to Bootlin stable glibc toolchain.
> 
> Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>

Applied to master, as well as PATCH 3 and 4 in the same
series. Thanks!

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
