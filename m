Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC45606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kVqBX2z7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E01D405BB;
	Mon, 28 Dec 2026 16:21:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NGpucOrmVqAe; Mon, 28 Dec 2026 16:21:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 663AA405C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474913;
	b=l6sNNgLVKabSnXkgHDStd3YYc5I7MpvoQ/2vRY/n5qhHJ1gkpLrcibhxdU8y/keLoTgG
	 d5X2I7FQ3F3x6rfVui3ZxjsXpDSaOIkOuKvDHtv+lCW8YbmLwfXq5iPTdSg0/UQ6VKMRG
	 2umJ4J1AdgnWjR738xmn45GGXeV0hNmFtbC1hfbSbu5VztJA9m7XVhy4KCf8CNF81idWI
	 BClLWaPBbb9xqkshlfpH5x0+gIz8sl/4t9IzBZ39zfNVnC1YXUSXXiPf3CKbFVrQk4dBE
	 vUh3sxEN4WhUJWyaW1llP6FP1FZaJsYfir7HqRM4Wj5tXbeuZBFUYaTHUjlZrg5u/gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=reoIADH6qhyTTbKp9rx1wJABeMZG/lJBl/N1ripDYzw=;
	b=VNzj8X4JDcwd7CKVBn5C2MzDsK5Ch/QFgU5tKx+d1R+by6XaPbWWf1NTNs0gP9BHd/0V
	 zpXDE9ulMP3N0TLDyxmCwPfazOZAlKGV8bh9O+crE4m37rc7NQwakPt9t+0uQs+FKteG+
	 Fv4Bach5szu8n5Aw4ngYgPPgOCD+27zSYYxIoPUFLDh6El+jYluSvJiNRNu5iLsV4HnNR
	 h2vU1GNboPwbpVN5PuoLkHDVR3BW53F43dIy9tCpoGrpYtSGECBShBLrjeBmNmpkZR10d
	 u8nYRHBvC3KgZNrXuskU62Ghzm4Z2O7t6c+lY7fKTQJA9ILIsooSfulIcxLdP2p+HgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474913;
	bh=reoIADH6qhyTTbKp9rx1wJABeMZG/lJBl/N1ripDYzw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kVqBX2z7De0NoWyQ9byseqsFTr3B3/W8WHi7jV0I+hMOtkZTJW64uDM9u87EqWoCT
	 EYMi1soTQ7GMTvPJ4bSBsKM8yFqTndEvu0oWr5p7Hzf9ryCEtI9DiHn4EuwpcdSjgw
	 3LmCmECrzScEKF6VJmJ2miqLjfa0MxhcXp51BasWka5GhK5XY48AtIAutsLlLHKLtN
	 Hq5tBySDKN9HEEhRA2DM9cCuUJvOEDaWsLKmlchdue8GS9M7zWd/mO/dkJEQYgWg5E
	 nNkwEBWObzXirARinomFmNxuje33FKdDTjpH89YxISbOi3EnDL26ewZ4mOdySL/qWj
	 dk3NOP+0k4GIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 663AA405C8;
	Mon, 28 Dec 2026 16:21:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A0FE2FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:21:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 808C080A80
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:21:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CUsd6XlhknwT for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:21:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B2CE380A5A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B2CE380A5A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:21:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D9E1D1A1C7A;
 Mon, 28 Dec 2026 16:21:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AD2BC60776;
 Mon, 28 Dec 2026 16:21:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BB35111550051; Mon, 28 Dec 2026 17:21:47 +0100 (CET)
Date: Mon, 28 Dec 2026 17:21:47 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Thomas Perale <thomas.perale@mind.be>
Message-ID: <azKMgKfUejxjk-Ll@windsurf>
References: <20261228170951.1736505-09-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736505-09-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2025.02.x] package/util-linux-libs: add the
 util-linux library CVE fixes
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

On Mon, Dec 28, 2026 at 05:10:40PM +0100, Giulio Benetti wrote:
> util-linux-libs builds the same sources as util-linux, but from its own
> patch directory, so the security fixes added to util-linux for libblkid,
> libmount and lib/loopdev.c were never applied to util-linux-libs:
> CVE-2026-27456, CVE-2026-53612, CVE-2026-53613, CVE-2026-53614 and
> CVE-2026-13595. util-linux-libs only installs to staging, but other
> packages build against its libraries, and link them in static builds.

Shouldn't we somehow share the patches between util-linux and
util-linux-libs?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
