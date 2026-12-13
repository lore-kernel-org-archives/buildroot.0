Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B13E606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dSSg3HSN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70E2C406BB;
	Sun, 13 Dec 2026 21:20:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xCZClrJuHRFi; Sun, 13 Dec 2026 21:20:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A3C6A4061A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196824;
	b=JSWxxlmwHx8Go0M7gBC39w4lq0MGZsxx90TC7DF61AqmMA83d8BesgQ4h/lHm3iQsAdd
	 zdoaQ5tKUfq62+wnVlseg2X/14QNtg5e801M3VErGjCkpAfmaXimRcDEDvPGUJD7V2JSA
	 r6YJ0GnIskJBpKpPaPq4PZGarmXi7UgS57Zf9LLAXrEr2mq95M4nRGJHUcWAdW97EysDC
	 YXv0ZYJR5SR/kol8CXLv7bIVxhcULaqWcWVq/vVC/I32pKyMtAUZLxWQ4noQFStois9c9
	 x31O79L/GKP13b88cdzY5eXkct5uR5ywANhPgRbJpMGDOuSESrnzuhd3ttq87SgQhMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=k2D1Ts7lcV8putBoXJqRnKB5/HJWC3qjKwN1Q6VRrd7yPzpJ+F48SO/H+rBVJkl6YAtK
	 cIvUlQgx8CkQMbB7r0VmuQNq9cx8krh6Qu/0u/8rO/hyDhBrg5EAnPWVM3Fdxr7jlz4NM
	 mUc/YtHlWgBbZ12nGAmw/yL1RD609iUOylg5A/hQDN2HGwL7W64YPlIuLRp1G1V/8x4GO
	 aDCSTV7mXYdxybhy2CNL5HLg1Yeo4eLM9VzXI888puO9amFPWtBJZenVv0XMzI/tylcCv
	 LDIE0DbLXkNrNfAbbE8XV2QVqE7HKFNprwK2vKHNWbNxqP9+U5rqJK2FIcntvCXYEeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196824;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dSSg3HSNu+4D4HlONObFN99cMJOwo5gXLE7Kj+m7rWhB6K/3z3y3paIvHdc8c9bKr
	 SzsG8EngGLYtmnJLqYh+7Sl5tHpbVgIYreLRnXjFvnydgdiJ0GlYM4lxiQMfgsM7Lk
	 QtjvOxC28SGNjR9gvycIWWlFDZLdlYkf8t+g61ZbFvRZx7tjgTMyBWCNnH89GpqF5c
	 ec1IRDHdFgVSqZRWT9xbjwARZ6Rj2SXG1R+Hhf96tgNUcvHr7Ldhln9A/Ms5G7/Twv
	 kFn4he9u8TrFK2pBfX79wzVRDMLNxjFDQChH36uMAabRa/X8RrUufTf7xWeiaOHu8I
	 Glm0Tex9KKXkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3C6A4061A;
	Sun, 13 Dec 2026 21:20:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F52F111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 50E49400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A4eyBnRMV5OB for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:20:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AAC6C40087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AAC6C40087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:22 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 0F6D6780371;
 Sun, 13 Dec 2026 22:20:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:20:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:20:18 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-10-james.hilliard1@gmail.com>
References: <20261210223840.3536640-10-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <aeb3f39237fa598204b8ca2e2421b359@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-filelock: bump to version
 4.4.2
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
