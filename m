Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF65606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Wp5JOmmQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51F53408B2;
	Tue,  1 Dec 2026 22:27:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m_oRCKAxcKGm; Tue,  1 Dec 2026 22:27:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87B81408AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164071;
	b=b5P1jA+YqEK10GW2+2MdizfOnR9GO5pInvWs1QQ3Q4x+eH0ifHpuL9w5MsciEaFEKfjW
	 A6mm4R7b4BYl9XRuRxNWsnN3yUSG1l7/9jO8c4DdWqxyub7lyAAw0LnUmo7o5jnbTM/7Z
	 E+HL4svvcq22tvmJ8WTXaifVrlGsJpYK7IMuBnvd4oGMUqnaO01J6XAElaoceMI1ye43S
	 z7HPCHG+5axaiFnOLhuQ7UzmdekXjkBcEUWLIVt/DG5o9+ravu75uTQoKukpbhB5pI0jT
	 1oYGwfgc+RVLqKq5mMXAOGXx3fyxQRE/vgfBHh4H9VaFJU0pkWge+j4E1ZumQ5fsuaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=PPvK6YyZclZdalRAhDXW3gq6nbxg4kmWFku/yQ090js=;
	b=prRrgyVTZHCeSdvXIeDzA/qf2WHTTX15MOCYaW+spgF3gpppvR8AF5f1soT+ci3oTUsb
	 WjK02EZfiBsJLrQ4B1+ufZFSu+RwLZI5VejTcCjZXb5JffvZUo7H3D/E3zaL0GPdY0prX
	 W6p0MqgmA7tIbHCu+IvFW7XwoPh+uIsjllkxIxyB74lXNg5/MgUJ73+A8SWP/orIbR2bp
	 ZdCf4Smrwt4sZlndZZVStDS+mCB39DG8aVOt0AViAYaOe138ZzzwXrb4ZTef2rJDfVj/3
	 a/E3gaMvTAcb/3klcHomnLeL8C2wdOUuo/rqY5tYvRx5WOWV9stIywgatLTy83Nnrnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164071;
	bh=PPvK6YyZclZdalRAhDXW3gq6nbxg4kmWFku/yQ090js=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Wp5JOmmQigKFXmkIZ8KSF0EMUR1muODD0vedY0ItpsXqkNaEsjxzmtiJWQjLATqAV
	 hUfr4kPCGqAZ0aEO7iOfxVioz93GMdJ0PjeMB7etLBMzaKOYZSD7FoOVjviHYoe5xZ
	 3XHi1QqPFSPSE/6IuOYWjTAGweL8YCOqNZ2w+vi6CT+EWkVcCRpOznvVgTu/slZcCr
	 /5gDiI+O4xbo+XNchd8kZqTSaQYIXjx10F+OVfkcJBqI4ewn3FDAEqjYNsFMEzw5I/
	 dpVKm9e0NL9maqjqPiJQNJSMQ8UJya8t06ZuuAkqTDxKcVXfz8KgVt/3kOsd2SQR5k
	 Flauuy4/UOI4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87B81408AA;
	Tue,  1 Dec 2026 22:27:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 82DEA2E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 696A14038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IUfvGQb5eusj for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7A0FB4008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7A0FB4008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:48 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 7160A19F57E;
 Tue,  1 Dec 2026 23:27:44 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:27:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:27:44 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <20261201020116.1873731-19-james.hilliard1@gmail.com>
References: <20261201020116.1873731-19-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <01ad1256947046cde505744defee3143@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-glslang: security bump to
 version 16.6.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 02:59, James Hilliard wrote:
> Fix out-of-bounds reads and writes when compiling shaders.
> 
> https://github.com/KhronosGroup/glslang/blob/16.6.0/CHANGES.md
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
