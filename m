Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49591606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OZ2gliFD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D99E606EB;
	Fri, 18 Dec 2026 17:10:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aqm9ewBVq9JS; Fri, 18 Dec 2026 17:10:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 43CB8606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613836;
	b=bCjJ0o1fuoClv4my555i+x0FnMSiHrCHvUcVeL1qtRHwgZuS+e8TPwEQZo3VKXkZeyFC
	 TB6mLdyQOU7d1rMJZ9bLOMEnzWLTiW3UwEKTShNMmDm9J2LdlIAGQP+Sax7ffYtDTNNr1
	 Dwu2MztdqA0PFH/ZdsagIL4tvs1nMS6P1Am2GQ5tpCfJfoSovMxLurd5rY26RZ4lhDZaj
	 tvDCa+oIdMRmlMum2mv/Xep2Kc2v9HdaELHdqePHCd2RXUTCnlv/im0XKlZvebD3e31ma
	 Tvn/3jsvnqAT04ccRjBOfV1B1TrzEp6TSocwpVy3qruJkOmK/vFZKi+ITi5ln1CCCaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BtQ6R36QRWqJjHHdvDSBUX5XgH544VFNhWJ2NvXUp/I=;
	b=kANqbEMJPpVGvOge2aJJWWC94gmICL356x3e9mEWLPxzMtPh/BEI5xVuDDp915eUjRQF
	 ihNyrHk30CcejWTXw9+SpLQuOX2Q9VdDSmH+3Cb0oJTdIGpWkJxPdD5ClNiEl2o2woaGK
	 9TUtcALoj3SuU3kDpdaL4WSEtIEnXzG33c5kzJUb3h7CquQsKJmwanHCxo3yCSwtx1dbX
	 u/U+Bk0Mzwx0bEescy+yiWNtoHNmH9cteNHkV2FMGQJzW2V2zF/AZxpkbeNQfTgNoGD62
	 UzmJrKzFfvw2JYIJkT+xljGo9Sjd7UhC93ondS1TO7uP+GCAGTetZdAof+17ixNkGUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797613836;
	bh=BtQ6R36QRWqJjHHdvDSBUX5XgH544VFNhWJ2NvXUp/I=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OZ2gliFDIuO3OdOSNGuiErPbSU+s5gqhiPfg6leTQ8LmHjHDy1caS1LXEolV4XyDM
	 6U2UzwTVRnc3lpf29GfE8w5NCdPT1+7I4eSA7yqf+jEfi6uC2YeuK5SuqmRG3sKtsy
	 4/0E0sohFLtfzFYyXI0x0vRsR4ib8q6rK6pNz58T9cI09NwWFlNFTt2j2j2IWmQhQk
	 Dq1DrNB1oBnTAYeqXUSXtceZ7Tbs/M3gMYOgNmD4zlfnbaRC/d4q0/+x49+xR9057o
	 Aq/ij/bt+QunmLw4X2r/Q4AaTNISIFlULRvNYonTkzj9tuIO3vIHBWKfo77ZK82E24
	 9Pl4F+C/ksxTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43CB8606B3;
	Fri, 18 Dec 2026 17:10:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1682825C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:10:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0807682325
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u1eQbpBHRLIM for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5A793822C9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5A793822C9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:10:32 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id E0A7D2C85397;
 Fri, 18 Dec 2026 18:10:30 +0100 (CET)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Date: Fri, 18 Dec 2026 18:10:17 +0100
Message-ID: <20261218171020.110189-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260204123024.1942659-2-buildroot@heine.tech>
References: <20260204123024.1942659-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/uhd: drop dependency on Boost.System
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/04/26 13:30, Michael Nosthoff wrote:
> When bumping to 4.9.0.1 in 7dd31d302133dd8fc5d6f44a42209fdb3573c51f
> it was missed that uhd dropped the dependency on the
> Boost.System stub library.
>
> See https://github.com/EttusResearch/uhd/commit/d8ae7867ab452eaecc28f06dcafae83f941be579
>
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
