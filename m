Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C0C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 13:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HZxNDCK5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 918CB40C51;
	Sat, 12 Dec 2026 13:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3lfRnKzCvFyJ; Sat, 12 Dec 2026 13:52:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EEBAC40C38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797083523;
	b=ATj/Xvu4GU0rJlY6WBDnT2St8WAtm6CLS00rTOg2W60quD5jyAL5oHppGOgsZ8iI7xlZ
	 uD9NkE3jvp7aDObFz2HwLC/QHyxf8kQB6A/iZu8BXRLVhkwfMQe9c8TQB9Sy3KNQ448lk
	 nGcNbhxqibnwWJSweyTswvAbbKa0Mvi5I2E2OnpNd1nbHAJF1GVeYl9DYuEq0p5KUC2A3
	 dQeDlf3T19wrOjeWrPp522ro+lce5jqsuhm1BOjADqJKytVbPXA4+HvRzYGG++ywNn97s
	 Kq+oNZq6tjbU8P137iuwMJxo7Jkl/iIO20QKrmsf3wgvkIbbRJbCPctZw4Nw5hxYLDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083523;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=f3TWg7msSVCgD2jaxuc4MrAfWVyO1+yrPvaZt8ODhRI=;
	b=sCSgb/dFaNjYnrb/BOVq5aaC+hTNaOXK/LVqvfsJGyfwmWISGb/v+mcP1ANDK9+3Tdy2
	 8vCQ1DMOL0Z51VlunburAhwdpk84v4joZFJrC8DAR8nk1k+1J3x8sFHL9YEn9jDL6epcl
	 0ykBt+nehLamYe1xZjGardpwXAWtKWk/WFL2VOo9DD0SphJkQPfKwnSghMDiCsqg4uGyB
	 odO7WARaO2pv5rbxlxfLp6W8sQc/o2XqO9f95M50Oo1Hv7+FgvlxWBtPDdDJklgHJQi2C
	 EfZIHRuun6NdC5znJS4Um7qhOUxNW6DFFFfO2bWkAOZ7kAfNM/BX3Yeo16HlBq3Pnrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797083523;
	bh=f3TWg7msSVCgD2jaxuc4MrAfWVyO1+yrPvaZt8ODhRI=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HZxNDCK5ddl8aC8kILgkxMznHbQUvWurE8gZzYOYckMqkwLye6/Vl4tB2knnXNufa
	 8Q9rVF2m4rRpd5IWLDlBS8i5LMYF7of8Ly99QsRk0STcluIg2jUuYC7m0QPCprHI1+
	 ceyFZ99cwxipcBsz42fGg4Czs8KDsHHtJHKr6/Dhi7XWH1k8VvMQ6nWZlFANSsgUWy
	 vQz/p3Hym1SXZ3uFrcoa+stY0wNyzesO7Ti2oZ0nGHYcQ7chK5CaCPqHozPCsshA8A
	 VH9WzmM+16ROYtd4U32Y4GUDgp7UJEV5cntAOV7zbFr1tS/qxP4wO+7NMcOGUBrXrE
	 rwywMb7aJ3UfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEBAC40C38;
	Sat, 12 Dec 2026 13:52:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 86CFD25E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 13:52:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79399606A3
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 13:52:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8mzHCyD97d8e for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 13:52:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1731F6066D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1731F6066D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 13:51:59 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 8E9375FFC0;
 Sat, 12 Dec 2026 14:51:55 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 12 Dec 2026 14:51:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:51:55 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210212211.3703721-1-bernd@kuhls.net>
References: <20261210212211.3703721-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <2023982613506d3c48a8dd215787d6fe@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/samba4: security bump version
 to 4.25.3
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

On 10/12/2026 22:22, Bernd Kuhls wrote:
> https://www.samba.org/samba/history/samba-4.25.3.html
> 
> This is a security release in order to address the following defects:
> 
> CVE-2026-110538:
> Samba AD authenticated LDAP access permits domain takeover
> 
> CVE-2026-120972:
> SMB session reauthentication allows the user of a session to change
> 
> CVE-2026-126983:
> AES-128-GMAC signing reuses nonces on SMB3 session binds (multichannel)
> and in signed SESSION_SETUP error responses
> 
> CVE-2026-120378:
> A domain controller can crash winbindd with an invalid domain index in 
> a
> name lookup
> 
> This release also fixes the following issues, which were already 
> public:
> 
> CVE-2026-125627:
> AD DC: by-value VLV search with a missing sort attribute crashes the
> LDAP worker
> 
> CVE-2026-125628:
> Pre-auth crash of the AD DC LDAP server via an ExtendedResponse type
> confusion
> 
> CVE-2026-125635:
> LDAP bitwise matching rules disclose protected attribute values
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
