Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10935606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UQuNWqYt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E241081135;
	Thu, 24 Dec 2026 10:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5jkCnqkzngw1; Thu, 24 Dec 2026 10:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 19C8D81155
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109976;
	b=cBWRnp/6C8ZawDWjDtm98h3e+eYTV1yapq/OcQHhOxa9cihO4kijn5FyZllwJuKLT744
	 9hQyL8tOWOHQ4A68kf3aLAhgEcP4ZbG5m/qnWrIkzC1CiwiS5JKU2Nb+T/3h+XrxlbBG/
	 ked+s02m8dzQGbjk9nEqIGvunVabHl2MDVWPLvCs31EBr9ubBHZxEfMkpIsdTdEn4/mSJ
	 yh2K9HaMFFOXT6NlYFlKXi45f6r+sVXWWauz3VdVe/jL80a0ian48GBfno1FFbpqe+Q4f
	 YTY9/y0LIp/U2GF5Iak83e2nsavnDykVz35L66t+9XIfrzTbN1a0v31YMCnp4mkRemw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fbMEocUUiShV7cHi2+fcYUs7+tz7G2ClqEFSUAdopfY=;
	b=elGEqwKSP20k8A0d8hT4auFQ5891xoEQfjRqo8l8GFJRHHzJREPra0Hb3mspIvRrhX8h
	 aeMj+aPBPNFG+8ZNxovoJaAIIKo+XtOJBxawKbPprqZdKihcxg5mMK4nIe/vcvDWqK/C7
	 SnL6LGc+8dpMUYDsDDvarBlA0q/vDxVQs+4XWLcBGdHCswd4Av2AU6kq7rUSlejM0Q5OH
	 YBohKEIdCYYehFsQPfrVSjS6UzwbXluwSypDC4ef2G5or9VOB9G2xSPw+P0QDyPkyyyFw
	 oTzSpWsnQwFHJseUJzPoq9bEGYOL2YJA3wZsNyz6jQt7VnwCSM/+son09xGF6ZlTvIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109976;
	bh=fbMEocUUiShV7cHi2+fcYUs7+tz7G2ClqEFSUAdopfY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UQuNWqYtcvzSSh1/RUpaxCHd3jBbO6PExKZWCd4L91CdYq9F5/cbvw3dzZYp54akB
	 9mYZKVKbshOP73P58MOV8nnegCpmE6dkUC8y6XQM3UsbCwZz+mGp0rdwkJx3B9GR/x
	 Emm+RQPTgwWxfgL5qECtkosssjeuhUzsI9oW3GxgHmQYroSxqbdDErR8gfhmieqsaO
	 JbXYdV8nywm+VRVD1l3+iJuaKuAh4HpdpIfu99hwybV/WNZuPGOHMVC/fJ6QNicy5I
	 moYXuvP45CzxQw7F8bnY9a1HDINPxLUFge/Ru8UroD57SZCJ/O6zqb5jGndgvzIlu/
	 PqdLKmeP0mynw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19C8D81155;
	Thu, 24 Dec 2026 10:59:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00F32D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA7E581155
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bLTq5nMmDHqE for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84531811DB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 84531811DB
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 10:59:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id DBEED1A1BAC
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 10:59:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A2AE6604ED;
 Thu, 24 Dec 2026 10:59:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5DC1C103C0F75; Thu, 24 Dec 2026 11:59:28 +0100 (CET)
Date: Thu, 24 Dec 2026 11:59:27 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
Message-ID: <ayz7Cu-EcEQ3WXJE@windsurf>
References: <20261224103401.305519-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224103401.305519-1-francois.perrad.86@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/lua-utf8: bump to version 0.3.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:34:00AM +0100, Francois Perrad wrote:
> see https://github.com/starwing/luautf8/releases/tag/0.3.0
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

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
