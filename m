Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDE7606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m3lxuH5k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A88440C72;
	Sat, 19 Dec 2026 12:23:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQq57GwEJoMF; Sat, 19 Dec 2026 12:23:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 589B340C66
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797683006;
	b=eqVYcgiDulilJ59QA+dQukfXqtupZzCgQsC26mLOQiVGARgQjZ0rV7hrLINRI5XT1RM7
	 WcKNLOhd1itGCpWJShXAmlKAGY5oQN5YOExhbqSvcqAEMIc/wF721FTm47pacxZX6gs5s
	 qjKXXJk991DU0QetOe1tFdJdUXz1yClHy6D6BOwNc2Tr3pcM4s8ckJwhQONy2+0LudWWm
	 3Go0jN6fBM8LPW+zVJEaO0QRvc91bQ5EjwIEAvSGtnxLGr1X5PEYBBYxV1o9qejRGeFPs
	 PpRJidOq/mZ4ghYhXHJan4YxJh2SvdqmlglN34y9o+VTpJSqXlfkbd8wfhnfuCXv/5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797683006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=d+4xjpTK8QyeMumW4d/kgs8OE/joMeDgATtfQHNc4bI=;
	b=njBLmyUlig8YR/THcvlYW7daXYWuRLIxnsiNYAvWg5IuozW8mUcCzH0m91SeMsOuMbMO
	 lqpfkNHIkgCyeyhBkiLF4Ndo4pSzB+Z2byJM0QJTzPmS1oIal2UDZEbzr6PluJIcbMYZr
	 sWeOpwIu/n7ksRLoqPFxD2Z1+Nn8SHi+YrkguVPqa+x62WV/EuJVwio1LEATjWZeNMG12
	 T/8aAZwpkOjh35MgpBtX+NbRUyPRn2r24spyrbsYQqS2YEeU1ZHY13aloQ+pHKgR8Fa6f
	 +xkAf99eZtmC4XFMm8V4HxeRHOHD97NOhDg+1y+clkmGhGj5B/GWGeDORju3CjUfmnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797683006;
	bh=d+4xjpTK8QyeMumW4d/kgs8OE/joMeDgATtfQHNc4bI=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=m3lxuH5kTZxegtmQCs4uiG5yWqXV/qOBq9wGZjsn4sLd0whUWqeMXy2yDSSiz+k0V
	 vYehKQAHcs3L3J8IVLGQY6lHRUnS3rfcem7UOoc5CtjMEmuZOuG0fn9eHUC3VY3A6v
	 t+XadFU0ALKJBQJzkk6PsIB/mhfrATlPu6M0b7hCQJFuei9hLapRugTnPCT5LoiGlh
	 z2De/9trT+68v3XrX9invs+pO3D0vNxE5Wferr9d/aWS+NVGcN22Pyf+Q8LhD6KVFJ
	 3geVR84DJSW3itpQlPbYo47X8yKrqbw/h+hZH+P9qPJXnbeRUztPMg+qNGMrg9bZmu
	 K0kCbg56aG5Cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 589B340C66;
	Sat, 19 Dec 2026 12:23:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 824D2D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:23:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 676DB40068
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1zQrfySUlHfL for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:23:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 37EF340063
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 37EF340063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:23:22 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id B66B1780333;
 Sat, 19 Dec 2026 13:23:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 13:23:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 13:23:18 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261218205005.1264098-1-bernd@kuhls.net>
References: <20261218205005.1264098-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <fc9afc4dd0c393993225a3bcfb893ec0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/samba4: security bump version
 to 4.25.4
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

On 18/12/2026 21:50, Bernd Kuhls wrote:
> https://www.samba.org/samba/history/samba-4.25.4.html
> 
> This is a security release in order to address the following defects:
> 
> CVE-2026-151236:
> talloc array functions truncate large element counts to 32 bits
> 
> CVE-2026-135115:
> Local privilege escalation via ncalrpc_as_system
> 
> CVE-2026-125632:
> Unauthenticated heap disclosure in the svcctl RPC service
> 
> CVE-2026-125636:
> Samba AD DC checks userAccountControl as a decimal value but stores it
> as octal or hexadecimal, allowing a domain takeover
> 
> CVE-2026-135112:
> Samba AD DC checks only the first of several primaryGroupID values in a
> modify request, allowing a domain takeover
> 
> CVE-2026-142144:
> Samba AD DC numeric attribute OIDs allow duplicate objectClass elements
> in an LDAP add request, allowing a domain takeover
> 
> CVE-2026-142146:
> Samba AD DC paged LDAP searches with numeric attribute OIDs use freed
> memory
> 
> CVE-2026-142145:
> Samba AD DC frees a running search while it replaces extended DNs in a
> modify request
> 
> CVE-2026-142149:
> Anonymous LDAP search request causes a double free in the AD DC LDAP
> server
> 
> CVE-2026-120375:
> Unauthenticated clients can make AD DC services allocate up to 256 MB
> per connection
> 
> CVE-2026-135113:
> Pre-authentication heap overflow in the AD DC LDAP server
> 
> CVE-2026-142147:
> Heap overflow in the Heimdal KDC while decoding the transited field of 
> a
> ticket
> 
> CVE-2026-154253:
> Heap overflow in the Heimdal Unicode string preparation, reachable
> through PKINIT
> 
> CVE-2026-154254:
> Heimdal interprets Kerberos addresses from the network as internal
> structures with pointers
> 
> CVE-2026-154252:
> Legacy PKINIT requests of the Heimdal KDC can be redirected to another
> service
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
