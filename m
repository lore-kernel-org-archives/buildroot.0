Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21985606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E4DF/wXC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7C7740624;
	Wed, 23 Dec 2026 22:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id izrq5Kshv5Sl; Wed, 23 Dec 2026 22:31:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ED7EA40712
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798065080;
	b=jvOPexJVOOlJXynM46lbHSYkuaAF11Eb6gM2+KQicHf4V4SYE6Kt0p8N1G4gHN/V6hRv
	 K6HxDESdxybaoB7if885CIoUcWAALoto7V/9UInaLDy5Kjf7aKvYt7y9KKwMNEGImLD07
	 reUex+bfP8zSvpjuejp2JEqgdUkbBxH6fGccIA22jyfk+/h3XVvWd6tehisFCoQ5W+tzI
	 nZOe1kqMd0G3SP5Xhod9sd7ng3UCP3VUU69sySRPUja6bAURXGBNcUJpg6tkzsLaKwxpF
	 GeqQWiZ3qqpU5HCHbjMIINBXPFRCa6DFnHxs0AV+JXf61oMaA1/Ixznh7bDesazXrCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798065080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=C1HWpU2H/SGzIyLhLp1XdHsxDdFFuSiAGVjI4gk2WPc=;
	b=TF1b2GGdMdGkuFUz7MG2hHZdSQUEwOmFHgF/9owQetPOZutxrQt6HpG2PUUCCPIZh/Pe
	 0D4DDYxfyosAOLR1kS3B4QXj46yECTgD+/8fBPERGWXS+OlJe/Hu6JJ11o7/Km4PC9d9H
	 GGU0UETOT//Z45ybNt+Qgl2jzxC0LZRSohaTur3TKHraWOZKDBHIlusLxE0hsMVXgzOiu
	 KrdprK7flAPdQNphGzAuLoFBn6M04Y28TUQNhsp0J5vgsiy+3jUgpHUm7AT/uBZ3VHcHz
	 QPPSiV1+qF9uuE8hM63GjJ29kwhwizw/PgMvTRefq44QbDeiGyOocS6OqatCD6SPf8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798065080;
	bh=C1HWpU2H/SGzIyLhLp1XdHsxDdFFuSiAGVjI4gk2WPc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=E4DF/wXCSjQEYzJriJ4G3Socb6fa8iJ8IbkqVLD99/bFh0es9fF3CUhEIyAioPkXR
	 drEO77CN+KyyfOzR0XIhM2pXZkUt7WIeM6n4OIt+4Yuh48mYZzzxv6RBkWcWxWTkPZ
	 XuFBmtH8CVM2tnk5tRX8FZyU1BmZwlLnEJbS6lRjWZPHLzyduuyWBDe7Cp4xeqZOAe
	 qaGZ31gKQjx9wREZBofZGxW4XjaDpTBiCs7b05WYa64vyXerNvmqPoHzoI1n+5CX+F
	 Il2cUl0YS4FdTVn+ngiFOWXj09Ylxi/J8izNy2pCrmDel2WLhS6gymFQmu+UM+71XV
	 jRcZRtREN+tuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED7EA40712;
	Wed, 23 Dec 2026 22:31:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 77E963C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:31:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 695D4400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:31:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UTYood7iqoId for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:31:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 41ABF4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 41ABF4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:31:16 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id D147320039F;
 Wed, 23 Dec 2026 23:31:12 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 23:31:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 23:31:12 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Fiona Klute <fiona.klute@gmx.de>
In-Reply-To: <d300d2100baf4e8a015541d18ba5560368e958e1.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
 <d300d2100baf4e8a015541d18ba5560368e958e1.1797090185.git.giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <312dd82c751f038aac7ec1e793c2e1ed@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/8] package/at: fix jobs never running when
 /var/spool is a tmpfs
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

On 12/12/2026 16:44, Giulio Benetti wrote:
> In the default skeleton /var/spool is a symlink to /tmp, that is a
> tmpfs at runtime, so the directories installed by at in
> /var/spool/cron are lost. S99at recreates /var/spool/cron/atjobs and
> its .SEQ file, but not /var/spool/cron/atspool, so atd fails every
> job with:
> 
>   atd[80]: Cannot chdir to /var/spool/cron/atspool: No such file or 
> directory
> 
> Jobs are queued by at and batch, but never run. Create the atspool
> directory too when starting atd.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
