Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DD1606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E1vwTn8y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A96C4068F;
	Sun, 13 Dec 2026 21:17:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YrxwTkDx_e0K; Sun, 13 Dec 2026 21:17:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9AD4D40667
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196647;
	b=Agl5Fidvh9q1VY1SShg/vVefvDV4ABREx/aPvQrFJuMhlTb/G0WelhLk96aFSLW6VwIv
	 RRs3f+H3nzgIkL2Xl3H+EQng87N9tQfUxLTOiwQllZuFhHlWoaat2p/kUqDD9sJDCzB9L
	 qAB5FB8ODCgoF3YWO7AGsfL3aj64gcqmDi5etzkJRCDf/0E19/L0IDi4Js85XzSh/uGZJ
	 YnoFMlJ/jIpIQSkJd/xWzsTGvVCodXaWVXcdalrTYJd84kktniysi/brPU0+zLxmcN12U
	 m1vvMbt7/8dCnfNrqusfMHLqXWU6QgLL3NU76zX4Z1snG4kwCaakCGxw6pPiVIWeiCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196647;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=mDLXo4AsRs1exVu4L0rQAnJXoZu2lILdpyNPdham5gYmNkdV64Pdv8Am9EAC1BS3Iin6
	 9qxt4Gf37QXtm1j5qu1ynzzt20pE0/+/4JVwv36gyvGd2yl54w4/oR8q6UQtmGeaXxtpW
	 FxvdN/YpcoymbEN84dbpZO5qdflVB531z5ol28sq34F5IirKrxRgJn1kYfeOgOBKjQyuw
	 syHPv1OS/QGXBMbdZDsMwGphwxgzfxrZU9hjSAEB84OfjCuBlnYUCxxj7MKJb5D+5Rxka
	 dzO0+xzBJJgrZsJpIIEIRl1u/gRrh9WojNI4b+YJbFBCJjMvmU54LOpvbEbpc8Qfrgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196647;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=E1vwTn8yP0Vzv2vnkQTBj0RjVMSWSG2ueoS/gNr2Tg7Kd60YS6Y8Rm0Fdd6+Inuzy
	 0tGtb54E0bE2hgvYnPsOYIVUB5ddsAq+qH+1A/+XsyId/g+PqOrHFnUqW5sCUvWFva
	 qL0va9ff+xZJeoCgzBjsK7uKGd1SX68uhio9gHMsSp7npReU7PUUQ7CrhYcvzd7aI1
	 rb8P7lgaifim1Zk3oNMjWda3Rq+N0Zt/c4v3wQ/fU4aK4WVruQnB8mAdUrmMc8DNIO
	 /RGrhfBQywPF1rb3zQYwYZNnzIa/r5Bi4rK7hrfM+ZXIg7WaqkAdQ19vrcmJz/F5Ug
	 bDlkuWDFJCTMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AD4D40667;
	Sun, 13 Dec 2026 21:17:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AE4F9111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:17:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9F745400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:17:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u5MalV3NTXpy for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:17:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 760E740087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 760E740087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:17:24 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id C8B40780395;
 Sun, 13 Dec 2026 22:17:20 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:17:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:17:20 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-1-james.hilliard1@gmail.com>
References: <20261210223840.3536640-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4b6e040a4cbfaa99173ee6608fd43137@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-aenum: bump to version 3.1.18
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
