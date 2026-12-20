Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38008606A334
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 11:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sLm5YmM/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04087409F1;
	Sun, 20 Dec 2026 11:12:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXzWgGYDRhYd; Sun, 20 Dec 2026 11:12:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04E2C40A16
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797765164;
	b=ITrLECOuKWS1sQuk1CEOtbbQgyRtp4wl5u6hQgkzjWbBrHGxLe2NMaBXTKUbsByWsLUW
	 mv//fRiSZ4K3iag/1qrKegN/rZmHcfc12ZOAKuylRDDTQf1B1pALovv4X5jXn9ZxJTuqP
	 Hn2lymJzx/t8Wu7sdp8DMsy2ivXcwUj/+N0rix/hcOUCGpOBXCjnpQrXhFZlvOJuf3Qj4
	 UQLA+yTZe/3wLymJr6iu+hvjy5AQMq2NFKC622BhDokrRDdZXgliTaEGKcGavCHyTOBhT
	 obpep+jpy2rLZqhaPaw1uQHUL4jbZsyTmvCm2FOw/eIqJ6x6z/2KyGJllpysL6bmafg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797765164;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=HZ/tZ6LIGk6qz/rc3bhVcuz8vdt4Xn321xxJ+RDrsw8=;
	b=ppqAFuCF2KY5qgqTGeQLqQcPITjagylcqFsHthlSpOS8uO4sPgXT5DUK1OJHElA2H+nX
	 tPdTzza/g5lx6y5t0lXB7vqUM/aAGuzYqmE61oQfYoWOy0PBKoAVfZM6FzoRJvGTQTsXP
	 fb6uw//dKX8R/YgcdnfgEsd/Dow9+kV/e7/RqPz58xsHtYMk4DLst7ahCCFHMTkzXpXNY
	 MTkkj+k0SKwqQdd7OOZCmBIVqLFmQTIFpVbjGRsggQ69yohJFInXbPnk0ra/I4KBTxshP
	 p5PqphhBS9inevBZoHT/M83pWi39C55LmOL0vNvrIP86nhMIEfNepTARtp2x2OWvq3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797765164;
	bh=HZ/tZ6LIGk6qz/rc3bhVcuz8vdt4Xn321xxJ+RDrsw8=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sLm5YmM/bXKzSHyfjTmAduZ7i7mxoFihyDoySpBby2p+c9bNwPDpXIhBcJS3xzlI/
	 69Gzig+B4nkYu+t7dzvsnvpXIlpKvyz+eCdSU2/nEHohIQFEYkvIzkJfqxGAb9jYT4
	 iW3LhLm0XJMdA2/Etmygbdpe6piAVVFeD24TLDImoG8PZDCTV06fus/gDTAEicUAqm
	 s2woV82GLWw8f00kMqbjDK0UYTGd5OVF2BvNDkMoP4OtYEr7A086JZOCyv+GUm1VHG
	 Ky+5M7ArfRom/1KNM0IJcwtr8xPOzlnK1vef/gtl2lZzzBeZ93j03Utj575H9oopUh
	 ev4dqyBBAbWWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04E2C40A16;
	Sun, 20 Dec 2026 11:12:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A368E30A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 11:12:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8856E80CD4
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 11:12:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wc5miB2UiIdR for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 11:12:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F6A680C7E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5F6A680C7E
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 11:12:40 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 168282003C6;
 Sun, 20 Dec 2026 12:12:35 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 12:12:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:12:35 +0100
To: Florian Larysch <fl@n621.de>
Cc: buildroot@buildroot.org, Patrick Oppenlander
 <patrick.oppenlander@gmail.com>
In-Reply-To: <20261220014740.2164-1-fl@n621.de>
References: <20261220014740.2164-1-fl@n621.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <5f1dc23d746838895d62242d251225d9@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/minisign: bump to version 2.0.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/12/2026 02:47, Florian Larysch wrote:
> Includes a year bump and editorial changes to the license file.
> 
> Release notes:
> https://github.com/jedisct1/minisign/releases/tag/2.0.0
> https://github.com/jedisct1/minisign/releases/tag/2.0.1
> 
> Signed-off-by: Florian Larysch <fl@n621.de>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
