Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBDE606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G6TYR2q9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6741340608;
	Sun, 13 Dec 2026 21:22:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6oitlVY-2IVV; Sun, 13 Dec 2026 21:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AAF7406C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196931;
	b=PtZE6Uk52q76gLT7dafrtUDXh3VjA4nQcySAIOl4mWiXqSCDxs1wZYCUIBS/HTZcPSIt
	 SvRsAsu8moM96iDlKiFUXrAaO0BfKbAwGAYEHs9Ll/LoBAEuiU8TT/UIVVMXSOnfx1TPJ
	 /ID/MgpzpHrrXrE8FmOiX5u1m4D2JEU3GvsIrdf1c01T/9Pe2JCiIhBDLZZD7zrIoKgyM
	 hppHBPzE2IEutwJidzbeH+eHqI4SSsDhGeEDSimIFoFgQAeYNvSA3kWoUQx+387p/n7e7
	 ghtmVY5v6tJS2KCosionJYIhrTrNNq17I3w6kJd/BMQBZA109cRpFBSv0PfEbMuKJiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=IRw9EjerFr6EjMnO34LMZD52580RMcy23tNaJS5dgy2oHQbgm4Qw4A7LkmglBCPjG1km
	 CAko8fTUyehTXbprhJDVy2EVmt4fXDjsTA44R7cFD1aTz3j2o3uXXPIf68kVrunsiY8ox
	 XpsqoyjYwe4Z4ZAd55pFym1U5whAZJU5TuOiFzA71QNu1AjerDIOreYD9rxQE4XMtjpHr
	 6ogMgHNQh3qM9vkTXEcLCLUupcmp7jXokDTC2WbJJJ8Q7s6mFnODUUadSBE2q44T8VbAF
	 07B6ubFLieoaGci+YuEG7f4NMXfJlaItZ1JuzmWicE1tNkPu7EwhhavPNOpLllhgYdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196931;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G6TYR2q9j8y4F7r6y0PpebnmmK3USsP1vNa3useIwZ6sT5GPdPhxE2IUCfDNogU3n
	 eeSpQbFaOSp4OAocxjbr2ga8p0CeOA3LK/QLmj2LKbV7Sd+la1/Fj16N6ZkbC7uVrz
	 WJm2YC/Os3JPclkyd/OiQbVi1/77by5Wa2uLceFXqJWidWoz29DkxvIgoeWw6smmHH
	 U1HwVhTol4aag5tN+u5Z1Ags/2OVTLkyJv2T7IVhn6nDff7cjTxiw4g/EW1MQ+850J
	 BaqOizONhvxLJjxTGG9rDT+6bJVWfDzlpPUDCEeq4K/or/1ojbwFIDZhKC/YHTfmh2
	 0NSiWMEpVckpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AAF7406C0;
	Sun, 13 Dec 2026 21:22:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AA7E7111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:22:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 90AA3400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tafvAP5TfCEq for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:22:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CF4DB40087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CF4DB40087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:22:08 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 2D1B02003BE;
 Sun, 13 Dec 2026 22:22:04 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:22:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:22:04 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, "Yann E. MORIN" <yann.morin@orange.com>
In-Reply-To: <20261210223840.3536640-14-james.hilliard1@gmail.com>
References: <20261210223840.3536640-14-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <6b1c770c950a44a0d3563366695862d6@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-humanfriendly: bump to
 version 10.1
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

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
