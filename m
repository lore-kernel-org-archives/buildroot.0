Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA482606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=otuu3mt7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1C7E80D7C;
	Sun, 13 Dec 2026 21:17:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C8vMkUG6UU-V; Sun, 13 Dec 2026 21:17:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E725C80D7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196669;
	b=imTZrWJg8mtn+8BTSTC8uJ+ostgWYgTbdlduPkwt5bia0wZgf9JrRelWbnYV/ASitdjD
	 hqZo1zaRLkpSVLokvl4f+E+84E87iVWY/3iVM4WJaSi6lJ/1DpDv8DQTI1coHMyWMCDi5
	 GtwLjKonjrrtZA4VzGaW8xj/b52L46y3QUInS2RdAUTip5dLEFNQrWdyQF7xN17o078cR
	 KAVN6VOjNoclCbXAGWznxIaGR0yTxDo9cMG2zp7bN1RZn0TE/MjjViIJAy6OJVS7B+tcp
	 BKJ891bMc7UlwN1lr0ii8A3MHyS1gkKe8hXtXiSsWAiHO4KHjtBNyf8ppwxCQGZl0kQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=Lw1cN+FyGTJJFko4m89PKFTUbf6hf0LdUL69Tof24aYnZYOf3fGPWe2aiMD8JqA8UC9F
	 bopen5vDw3bhJPQ8f/Q/Opqd157L/COAMZjPyFeOp5kGbapw1QAisfNF4HlkwHMsV2BkT
	 apgebMPgoETGW0cQ28+JCnLyoJUQdrcWXcRmnSnyOsjRxMSgkuBtZtxrj7vRWatfJX31t
	 cFo2NpCjDbvztBh5dtOWNsbKUjVlokF0qqe8KhRXxxC+EcSxr1AvpIdJGDIIvgMfrQ9Ed
	 6Qen73un9YeHFLMFEqaJ1Ts9RGuntzJwSR2m7vpthGnuT3tuqaysE6Ed72ZR3b2a/rg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196669;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=otuu3mt72Pw0cyKqXyQ6f1qMaCUStSXqhQ4QWR1eYVqZ2SWtdbqAWTpntYFQndZ2M
	 M+kGaNXbOMdogVS6XzcrcOveIeBkzDJ3jn6CuXOSRSaQvT+pyp1dHNT5GC7eSjwIME
	 iwDmiNTvDe1eTXE5QvWUlJ8mJuSkMO5qywuoUEuszxzWfpa/yMQZ/O/4G7zntYlDAC
	 Jk4/EQBZ2KK4ub4DytcpqH+UHFGU1C1GCO3rzItCOlSTU7h8Jv8P7XXmW7FBx1rNU3
	 WKx2w9wCcEnIJhxTiC2SxQM/P8Fh7VhZX3B8dAF8KLUY4vNKj1NWHKRwVUTKlO2+Oi
	 /DI48ZwtdvogA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E725C80D7D;
	Sun, 13 Dec 2026 21:17:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DCEF372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:17:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F3A5F80D7D
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:17:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ymAqc4Jh7nE for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:17:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2DF5D80D7C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2DF5D80D7C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:17:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id AC1FF5FFB4;
 Sun, 13 Dec 2026 22:17:42 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:17:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:17:42 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-2-james.hilliard1@gmail.com>
References: <20261210223840.3536640-2-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <041617a9096b196dcbde1f4127e55d78@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-argcomplete: bump to version
 3.9.1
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
