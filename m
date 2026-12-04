Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84185606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qw42nibn;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=hqkE/fTF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CB9340DEC;
	Fri,  4 Dec 2026 08:32:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ndPgj9hwGKbJ; Fri,  4 Dec 2026 08:32:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8BD7540DE7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796373153;
	b=CAu0BgC/rs++9EitSIggekG1RZM4iFz1W3aGBosuM9LEO+zJL3GNK2pxYKlQ/ym1g73I
	 Hv4TOLdMPvkTr6lRJEt89c7nWmfewZgKabzFV0Se62OLwPgankGtdjPJ8N+ICRdeyQG5T
	 e5b5bAfG0uQP0lPMFD3tBWHkjxfEffYH1NOtC07Ar51kQi1bTGy2rYPcwhXdUW31ehQJ3
	 O44nSxZ7iCGLq+fsva2nY90R5F0RdDwT/HroMHCeCLoLEu9Fs6clcZ4Xm7E0i0mQ/Im9W
	 0xmn/VfiRjNqYLP+8B2KaDRiX5KrTucyqH8/W+QAf9wPmNe5NMbrzp9zPSERsWjfnhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CxMnXMROMuCl+Hn4QtdzgZRbegjl6BVl/JX3tEXTF4U=;
	b=JvZFcw9YjZCtFtr9kCZ3rwdnS4U3qCGi0q1p6eMQ9qfT9au7CLd25uOTzYi9KnxC2R93
	 JNzYSEvB4jU5vqDIUXAJ63tEs/a2892ZUSKkdRKhsSAJDFxUf45bPC6sxe3Q+B9BlfHOv
	 v+Y5pkZoW3mvwwpeF780DT5jJMl1QDS/rmm99x/iDMvKoMTyI/p3L/6INMZwxNwQzodaF
	 8rGHW3xJWPltVr+aG7+hR7RBICHFW8dZBUbk/D3uDd12dE+WM2Xj4hSVnZf3pVDgtqtoN
	 HqdaAHwkUSMMftKxEw+ZyeXqq5lvq4Bl2Wp2upCvKMu6u8GKLoEiz3iU94GO7PQTaMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b="hqkE/fTF";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796373153;
	bh=CxMnXMROMuCl+Hn4QtdzgZRbegjl6BVl/JX3tEXTF4U=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qw42nibn3Xe+Q414iZiiWWLnASFvZb6McMXv6pneMhlzVIKMq8dnc0g8/jFoctzZ8
	 PsJJ1Q0rJ27v/fWV7NfvMoGNrkTDHaZ3qi5+Pia5WWpZKPt8yhruWSokIpVWpXtE1m
	 zGR6RG1HxgHU2ZNoVMFgewhLWuC5xLBHNzRKsvdZDUoiz+ubg4dWjQkz5HdG40mmN4
	 57V/IMZOOFhsw3iephqE7Ni1L+gKY8bt28HKPo8CKHzCgffAP32PW1P5mkXkJdGWdH
	 fGOlHnpCuUgdNtKccCTjd/PXe2gAgqUKd9JsGhI6z8Gj9GngdhCcVd4jChuuNyfKoW
	 h+SZ6zX4qdLYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8BD7540DE7;
	Fri,  4 Dec 2026 08:32:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2CE3A2A8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1E83F40B62
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Mt-7kz_t_JG for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:32:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CA35A40B15
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=hqkE/fTF
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CA35A40B15
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:30 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=hqkE/fTFvWzivwM/aLekKZ8iTfNdObBc8Bu4UMCL8mZwT9gJiQA1PGSXK0YZhWIwjYkttEYRn1w1D/NXIWx8EKsJmc0dXDH+4X3jYHeXWUFy1cwRNcCZMnqTxuDX+3wXvu00ON6kr1QWtkRMtBhC6rtEKhRVgbY5Ev2chQ/JEPHvNirCdaJ4qjWTc+US/hRV0tV8vdrE5h8X9fQhh3TUFZZCzfnQ02grVRYBVrT/ZusQCcESbdVvwsI1z9HRozm5iCkv3BP40SP80rR/mpY1BUiw6rmLQ8LwGiFqD9ByDqydv+17KtId4rovBhiHO53j/zqDb4+XfcAitv853lTqPA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=3u/4VG1NxHjiFGxXSV1CLuj6n/pv7B4eIxeL7FNU9/c=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -813907080; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:32:27 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOiQ-000000092xF-06fN;
 Fri, 04 Dec 2026 09:32:26 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201182108.76365-3-bernd@kuhls.net> (Bernd Kuhls's message
 of "Tue, 1 Dec 2026 19:21:08 +0100")
References: <20261201182108.76365-1-bernd@kuhls.net>
 <20261201182108.76365-3-bernd@kuhls.net>
Date: Fri, 04 Dec 2026 09:32:25 +0100
Message-ID: <87ecbxla3q.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 3/3] package/kodi-pvr-mythtv: bump version
 to 22.3.19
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/janbar/pvr.mythtv/releases/tag/22.3.19-Piers
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
