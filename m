Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98236606A684
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GQKw4sRC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64E9380C93;
	Tue, 29 Dec 2026 12:43:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t93bPwejEM9N; Tue, 29 Dec 2026 12:43:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C044A80BD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548189;
	b=DLdFtFipNfJIMQqEYVtMYIYZW8W0WvfkheKi1sbSfMrsAeB4v8mZP5dYHXt5yHnYQe+B
	 qyS2INfdOwRUm0Pf9BBdDWzLVGwrKbWrcPZzss63L5cHomDsDcKw/bak+TI9/1ggNgHl5
	 IOTdknZy6FjvfqiB45IbGUv9Xg7/QED06ffm44oCwmoVMR5W7cc7ixiam+xFeh/hI3OR5
	 9xFqF67Gs+Yb7HAd7aHCVTAgjAfA8VYUjUvU/+YDhKLusB0pmptCzgebbYtuHWv8rY8Io
	 9KYPqaIivNs+D0h+RRpAgSM1HdyD8dXkFnb5AXUtbQeD7/qEsNj73x6WvBljgB99OYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xXatMwsqZ2AFyBdh5+ZpoIqVUbYktrRzv988FT9J8cE=;
	b=mMViR7YlFWQjOhEEE0G4CHmIJGywkBBJpBDM+VcRqhFx6qz1nw9GgH6ezIqfRKsH8TDn
	 SxiBYigxd/dljUWNWp9UpXqCdyriRM98TmsdjhNdprMCTgeBmDGmxN5Njo8z8ClppKhKH
	 RJTuqo4xkZ28Hxgrs0fei3HO2Ix9IZs9UrZjlMvok0sipm+pk/8s2Qi+iwzou7lRCnYVr
	 RfOTDQBnWQA1y2RQ8Kji8hoCUZ/hCrlA2a3k4681PnnWkoZNl4VQr7XkpkjqEfvyjxLbH
	 8aKLUUTuNGtlghpiVRy+ZZgSKj0zzRRbU/ofdtZWMWj5Qg+e8mYMGfb5eQyZUntcAOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548189;
	bh=xXatMwsqZ2AFyBdh5+ZpoIqVUbYktrRzv988FT9J8cE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GQKw4sRCdulHyvyz8Z+5ZpCZrx35l1CsBGrNKVLihB7gzYX0mMm6Shg94jM9Ead53
	 R+IlKDWzUc9aJsPAYuXRuFxENW7IELz3Kw0JlmVDwoS4KUqZM3JqcBQ2appycyH5re
	 OL2S7k1+dyzkOsI/eQnbIQX3Ugx5f0c1xC54izdIWE2lKO8BVB62iE4vrfiAOFfNzN
	 MM0eXTZgF051DTo3X2EdwNuFFICIrm1K94mZJSK8Pq3Ci9vlvuB0B8DoV3Lj/6pH1n
	 CJr456EEjrG7gMcQ1zCC0b12o4Xpd30jOZVSUPjXEjsXcpy24YapM9ZUEa+6E9/asu
	 NFOjmF4Gho5FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C044A80BD3;
	Tue, 29 Dec 2026 12:43:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 468EE49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D055606D7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9qekC_k-6pJW for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:43:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 38314606C9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 38314606C9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5DD2D4E41B28
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3353960772;
 Tue, 29 Dec 2026 12:43:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5C5BF11550051; Tue, 29 Dec 2026 13:43:03 +0100 (CET)
Date: Tue, 29 Dec 2026 13:43:03 +0100
To: Viacheslav Bocharov <v@baodeep.com>
Cc: buildroot@buildroot.org
Message-ID: <azOqviBte8p4br4L@windsurf>
References: <20261229112752.11263-1-v@baodeep.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229112752.11263-1-v@baodeep.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rtl8822cs: security bump to 5dc6204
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

On Tue, Dec 29, 2026 at 02:27:52PM +0300, Viacheslav Bocharov via buildroot wrote:
> Fixes memory errors in the handlers of the files under
> /proc/net/rtl88x2cs/. The file odm/cmd is writable by everyone, and any
> local user could crash the kernel by reading and writing it in parallel.
> 
> Other changes since f4263fc:
>  - build with Linux 7.4
>  - WPA3-Personal (SAE) connections work
>  - system suspend works on hosts that do not keep the SDIO card powered
> 
> Signed-off-by: Viacheslav Bocharov <v@baodeep.com>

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
