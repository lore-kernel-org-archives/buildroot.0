Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D6B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A1RucJFw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D314B80B5F;
	Sat, 26 Dec 2026 20:59:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3_VmUw2d1rJ1; Sat, 26 Dec 2026 20:59:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 10E3480AFB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798318792;
	b=ki9YiCytPnJOF7NfAugjC6s3lFMRlU/vQ8O4w6dwmVTUV/PeH0vjZxBOAibVYIdIn2Kh
	 PA7f0WawvPYxzMMcOMUiZZR7ScFJgNDyIwGceVkf2hrMSRSo77br2JFTZrpuhvzVpkGq+
	 Qz1sOQKjKGwCHcc56LvXai2UaB+hya3FequYOiSki5fAEZbtDWlFTiEK4LdPxYKEEI+3P
	 715ZuPJBzQOoVpKOzXzN3gd1rGvDJ2tjeBe50hCyHP6dGAY+eS2FLzqZOXP3YnRlDQnok
	 Fu/q3DlhByeu31846JX051XkV0/h3chK2K+9yFMQObHNowmGIQqpGeWXo00NSJnsHWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xjZhOsN2T41wbHtt1bXF3VVwL/qtowkwxm6x+QsN9DY=;
	b=VUoGM4xgLcnFriXy7fijB9KDFuxWDT5MBXsBYsFij9FbpRPOClyzlNgz1PHE8x5dYnFh
	 A+URATiiAwIoJt1+DBMXssh1qNfX2pdpLbnYail/biwSzwNQPrex+0ePZGN1gfsxJkOOR
	 EHuWDzf3dh3yHw8t5Jz1mdOAXv0gKuyXu5ze+n5cvePRVBKvZmsQ8OAzboB85iD1U8XsZ
	 3pgDrx8cjIXBhzXRSudtwzlwTKQUGINLUidXf2UN7ZgcZ6YQEScYlSjYW+b7e0jgBd6WD
	 D/9sUf4BY1GrQVdO9v/lc9lIisB1UPaJz5fKyaMTshgFJmN7pdiD7qEXAzuyXhjolOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798318792;
	bh=xjZhOsN2T41wbHtt1bXF3VVwL/qtowkwxm6x+QsN9DY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=A1RucJFwteCnivDv3Pg23OiqQRqA8JPQCRxEBNutHs33WaD/bLsgCSH1JBIXPTVy/
	 lHRaHwaDryqG1mn6WU2G+i44tQQdx1f/VjlSn71vyncdaRglkoXKH9L993s16Yp4vc
	 N4VWQs2mBaNYf/5NqgSxfdeI8PPWXX/lX+SCAR/v5gWx5qHgjpClqmXPfv4VxVwfWt
	 rG7GHGlzuo1vlmdaTOTWkgQ+nYYVVhkud/i8HAj4hUyfke602m3fxTw23O+E+iPD4e
	 +NAZo4L14aJnLN9bVl3d7eVv1WQppiVIz7ri5rqsDdTToGmMNrv1XvWOEZ1pP4KZGn
	 korV+EkOKxNvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10E3480AFB;
	Sat, 26 Dec 2026 20:59:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5C68D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:59:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BC37C605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:59:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HeI4mMyyR3KO for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:59:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B5F79605D2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B5F79605D2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:59:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6A8144E41A33;
 Sat, 26 Dec 2026 20:59:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3D372608A6;
 Sat, 26 Dec 2026 20:59:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D1A9A11550051; Sat, 26 Dec 2026 21:59:45 +0100 (CET)
Date: Sat, 26 Dec 2026 21:59:45 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Daniel Sangue <daniel.sangue@sangue.ch>
Message-ID: <azAqvekp6Nhwmdry@windsurf>
References: <20261226202235.3634259-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226202235.3634259-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/libftdi1: fix python bindings on
 32-bit targets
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

On Sat, Dec 26, 2026 at 09:22:35PM +0100, Yegor Yefremov wrote:
> Since CMake 4.4.3, FindPython rejects the host interpreter when
> cross-compiling for a target with a different pointer size, if the
> Interpreter and Development components are searched together, as
> libftdi does. Pass the host python3 as Python3_EXECUTABLE, which skips
> that check.
> 
> A proper fix splitting the search has been sent upstream:
> http://developer.intra2net.com/mailarchive/html/libftdi/2026/msg00022.html
> 
> With Buildroot's host-cmake, this affects 2026.11 and later. Older
> branches since 2026.05 fail too when the host provides CMake >= 4.4.3.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ff0bce633aea155d87437a12f183aaf826b7f081
> 
> Fixes: 8f2228d6c9e2cc1e8447c3555d89495d0f9ba53e ("package/libftdi1: bump to version v1.6rc1-2-g92d657b")
> Fixes: 612460dffda7566bce48ebcfb257357315ae73e7 ("package/cmake: bump version to 4.4.3")
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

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
