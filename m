Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C78606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JlZpb/bn;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EurOtIfD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D86E240B74;
	Thu, 10 Dec 2026 16:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W71TMWV8Q1y3; Thu, 10 Dec 2026 16:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0605C40B79
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919464;
	b=jrwZTLDBV6jYtZIdDJISX2oqFsT+J8Nmyz2XVCOaAv/b5ZAY/2wgLg/UsXPzdpLJlvq/
	 chJcvh2+P4lLaKuGNhV8uMHcLuyxanvDDBlEQi2rob5ZhS1gSTNuvnGmM/8gQrcZJWfZ2
	 Szrs+GlZrtEhbpB7VLTBbJoeXmJdnBXJHte26pgqNANNlzYrcZncsH29oO+SHxqTyaSs4
	 sbkHUkxBKCpw7FudYOYnD/8kQ2fZYpmHQSes8ZM3KflcqFLFhlNtiaHdBZdEaABcYI5oh
	 glcsMQGOU8bzjI2HMffeZPPriaKbGv+9d3nixCzrGiv5pZGaiW+MNqgvkDxFQLCASAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0ILz5ZgNWuWTSbuW4+SZ378UUvimI0wK6KllCqg/0xk=;
	b=LltgcbebjhFcTEZzRjV0brbceFZiPgirgfzCy+6tM7ewE+8ubj876elUuJ2sM1L3A54u
	 RQpWumx2yvjKKNzOSTJtgjy9/deynGhv80AsM04qxRzZI83oI/CQRTHTz25+GThDPHkpF
	 rS4vnOh63i5Z1Hk929SOkMOdvTauLrmj2DQV1IMdp7Q+9AVq4KGTaRWBLDUGkUZaf8m36
	 m9dewwUneIRS+mIjCHFA9ycDSAYeB0fpq3VDwdpy70u2mlCuzdQ/F6IMGwss+mpqmhkYb
	 g6I3ilPqv6dLZ0q+EpUWV1mhb2hL/lCRZjuJ5T5cpoVcVkOsS2CItMzQKYCp3VIgwcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EurOtIfD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796919464;
	bh=0ILz5ZgNWuWTSbuW4+SZ378UUvimI0wK6KllCqg/0xk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JlZpb/bnngoLCiiAnVydyRy1DFczuADu4jBXtyMadnhadfubAkJ/ZJ1sAHJSHNgUF
	 NxvE21c8mfQe5bYN9T3fMoBa0Tt6IwNCl9mIC/mBjk8EHMuIE7o2fDBHKhQYkhUlE3
	 +cOzBdU+3Q307IruNxwCRO5VlgwDUtbVVwQlqD38JZUruHkQNv4iNU4d5eMu1DbEQJ
	 SzS+HeUWEcjMnObSjNrAox++/QyeHdACjJ1vdyHgxDS9ZUcjon0ztJ9ytdjFuvy0bp
	 2kiqhTJ7wJOUuM/+WWzj2MZMDVg7+c1oVVlqPHI3qvkUEdX31EuErA2WXNNOyohlO0
	 is8+fx4dMgbxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0605C40B79;
	Thu, 10 Dec 2026 16:17:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AADD76E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:17:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 30D2240B79
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:17:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ewbFcVTLRlqq for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 687EE40B74
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EurOtIfD
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 687EE40B74
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:17:40 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgptxBSroFYYXbgpux4u1i; Thu, 10 Dec 2026 17:17:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796919458; bh=wUzrfNsa7lCic67e6YhtDg5dwcK63PCIDnAhqAffwjw=;
 h=From:To:Subject:Date:MIME-Version;
 b=EurOtIfDjFEPL27hsXjeuP+6OsXFHnGMOdsfzgT4BrSaCbwypcjwq6QPV5kPaLzlv
 xY+j+1IdYNhPIEfEXAkEY9Fk2LABoZu8qGKXxM+V9S9HpsW0z+RRcT2bwr1yn0Ar4v
 fQ2CdUAJ8NKsWndnS3N7rDMzeLhWRNZGWsDCA7bfcoBENCrttkxvCOR6B4RQ3nV7Cc
 tGVMAxQh/d5GvWiyUoSNuL5JxgNS4ODg/Q1d6e3sCO7JsYygZ2h5yv79XTw+notMWu
 +Aiwmu3T+SfNQT7O/dp0POmCY7VE7LDI6HcWFKoBHaRAw/2u8ijuzcfE9nQcOhm16K
 oDjjZ0sQjmRlQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 17:17:37 +0100
Message-ID: <20261210161737.1769623-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260218062831.545089-1-james.hilliard1@gmail.com>
References: <20260218062831.545089-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA13s2hlsKQ2fSeUoEjauK6dhqOhnAmklZOdaj8pwtW9ndpDntKZQoTz6uwNWy/B/RJ6eP9u7XqC3W/Hq+unUrQh6mlsGZsA5XtjvtobMeOJhWnvedsT
 DhA1PmT282Qw4jNYSxcAu+Y1VxJGwaMoKAfUWOoKfIMIDGrI5NtzQUgiF4atQkqcb5qt/lUnOm1DhT23GlWL923wQowaeBceNDgSIrqsFtlzFWjaxF1cV4uf
 nsYf+EwiwIz9y2+/fl9jJUK7ZLRypNxkY6JPtMNfwzQ=
Subject: Re: [Buildroot] [PATCH 1/1] package/lua: link liblua.so with $(LIBS)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On 18/02/26, James Hilliard wrote:
> The shared liblua.so rule omitted $(LIBS), so direct deps like
> -lm were not recorded.

The fix makes sense to me, thanks for the detailed explanation of the
IFUNC failure with libinput/weston in your follow-up.

>  package/lua/5.4.8/0002-shared-libs-for-lua.patch | 2 +-

This does not apply anymore: Lua has been bumped to 5.4.9 in the
meantime (commit 6fbe63e14c), so please rebase. Note also that there is
a pending series removing Lua 5.3 and adding Lua 5.5, so the 5.3.6 hunk
will likely go away and a 5.5 one will be needed.

> ++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? $(LIBS)

$(LIBS) also contains $(MYLIBS), which for the target is
"-lreadline -lhistory -lncurses" (or -llinenoise) when those are
enabled, so liblua.so would get DT_NEEDED entries for libraries that
only the lua interpreter uses. Would it be better to only add -lm and
-ldl (the latter needed by loadlib.c, since lua.mk sets
-DLUA_USE_DLOPEN for shared builds), or did you intentionally want the
full $(LIBS)?

I've build-tested your change rebased on 5.4.9, on current master in
the Buildroot CI docker image: x86_64 glibc (Bootlin bleeding-edge),
lua 5.4 with readline, libinput, eudev.

- master: liblua.so.5.4.9 has only NEEDED libc.so.6, and your reproducer
  fails:

    libinput-list-devices: Relink `/usr/lib/liblua.so.5.4.9' with
    `/lib/libm.so.6' for IFUNC symbol `ceil'

  followed by a segfault (exit 139)

- with your patch: NEEDED is libm.so.6 libreadline.so.8
  libhistory.so.8 libncurses.so.6 libc.so.6, and libinput-list-devices
  runs fine

So it fixes the issue, and it shows the overlinking mentioned above.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
