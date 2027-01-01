Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C284606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gKocsf0u
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABFCE608C3;
	Fri,  1 Jan 2027 23:18:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oBN3ClBMNnd5; Fri,  1 Jan 2027 23:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A33DA60639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845511;
	b=lsHP4zjVS7tEx4YkU3WIYoJZNMMWmqGysoP3gmf/FMwF1tNy7IQyAfMtDcEel45t1ULh
	 80Rh8RHsBoI5fFTPdsIcHGDxbcUafZA7RGmei+vmsbY60A7yqh0dPCU2lGb4v4KslhrTo
	 jV7s/5vDcuDcqKqmReN7lvulh0rm7yzojzIXKaTeqfcQl5DVNn98SfQgJtbj58dgszXUN
	 abuuhA3jmEdd7gortoIjv23IYpZlR07ywrcnbXDsYiIoiiHVPEaFMJFTZVPmT601Q07K5
	 RRN2IAxsEFg1B556rdrAZdSBUKpnhy4vaKpEJ5ZeuHb5xivPEiZuaI7/qldVCcRUOqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845511;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QzSIGTPYfIn8irQNk4RpJeeAHEmuZfioGT+aedW1QBk=;
	b=QjUOLUe+sbZxfycId3Rnc6b0DhQAjfmhrLkmr+DDAN0zg0YMF3st0WOhItbAyfCzwVq9
	 MKWkXKde8lwDAwF/ZkBExZD7XMFJf2mAfrHHGjeoXeZqLqfESbvTPJoKsAiiU+WW636Wj
	 jd5iscQCY++MC8gzQ/beD5Sf5gq9OM6ZJrlJ5q5Y+1u4h8cEla4guXsoFwpY9Cr234jga
	 utAe7nVtY8C3ZGQU6uLNKqwHXs8kkOZLeiUncZnkKuyjGgpUdmgL2mb7Urvhs6zNRALvB
	 d201Hz3z5uWiRBRWm7u85a0QH6FRSR982hOUc6lsd0olrGoBp/XJ+Q6SLEOYItrCuHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845511;
	bh=QzSIGTPYfIn8irQNk4RpJeeAHEmuZfioGT+aedW1QBk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gKocsf0uuZ6VCkgtsoJ2WlbxGr6eW7giWTomtrl1ER6+rTcD549V+HOFb1C000AyS
	 KWjUI2G0sNvFa5DC5nHIKsK7gewZ7lRzORpk/6lrx0nYE4ZYr+IU+z4lFbiKXgs2jv
	 oISJl14yHs6Zi3s+gbrirIQLoavDfF7meHJ+0g93763DEkgVUxvVKPvOINDxgWWy+R
	 QOxnFdgUr+lZH8BXlfwr37fNB5IBYc+Dfi6IAqJCjXAM1ow1jUBZhRZMcyQuohkh8E
	 dd3aGU0s+QSLfblzUS0AS2kQwMUGEYk/W8KXy4S50gPEk5S4veeDI0KFiwfL4N9ahG
	 nVXD4biGQed2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A33DA60639;
	Fri,  1 Jan 2027 23:18:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CC98C960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:18:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BE964400F1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pJDQphk5wk6C for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:18:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CCB7840071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CCB7840071
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:18:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8815DC6344B;
 Fri,  1 Jan 2027 23:18:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6CE17608D0;
 Fri,  1 Jan 2027 23:18:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6E95411550051; Sat, 02 Jan 2027 00:18:25 +0100 (CET)
Date: Sat, 2 Jan 2027 00:18:24 +0100
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Message-ID: <azg0JgF0wS651bl7@windsurf>
References: <au633l1ukAk4oeRs@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <au633l1ukAk4oeRs@waldemar-brodkorb.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/chawan: disable for MIPS64 n32 ABI
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 06:32:14AM +0100, Waldemar Brodkorb wrote:
> Disable unsupported MIPS64 ABI.
> 
> Build error:
> /home/autobuild/autobuild/instance-1/output-1/host/lib/nimbase.h:274:35:
> error: static assertion failed: "Pointer size mismatch between Nim and
> C/C++ backend. You probably need to setup the backend compiler for
> target CPU."
> 
> Fixes:
>  - https://autobuild.buildroot.org/results/357225ea23bba6d969d6e82795150ffa92be2065
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

Applied to master after adding a Fixes: tag pointing to the commit
that introduced the issue.

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
