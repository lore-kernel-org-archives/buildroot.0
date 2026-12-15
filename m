Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1836F606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 21:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b3cEStV4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=U5/wEVxu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB52640E22;
	Tue, 15 Dec 2026 21:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wQ6QqU7jppAM; Tue, 15 Dec 2026 21:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CDDBC40E23
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797370522;
	b=RpMx3Nb3Y+7ryyFtPfcZxVS1rYqnZAbpwx7YhR6JaT2cWRtcqjyqHaTlBSO81UIlZu6a
	 HdbIe1As7qX7nbAqfRpqdC7nXkNuyiBqvQc1kdlvET1qQvCRYRtVA6A0QQQDhF4aXu8JY
	 zS1Kfmhu4kQoWOnk3yvFy0SSpt+jCLLsC/GTIHFzbISuumj297qUDv0eJ5fad5APcl68y
	 9+PiUMTh8SmGt9bd4n1LAb2NtLQwi6PFSTUyWfyScnbjJWPwqyRLZ18C81oyq/Uka/eQJ
	 HB2P7VtkZ2RhuwQhJGCy6EogHJJ1yBCwhCUoF8lxnB02TybrgFFU4JRoBP3l3iRT8hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797370522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q7m6x4UVdA0I0bHA5+fIp5Z66xuSR1NSsggn34gJ3jc=;
	b=GiQBJlq+spqMVjusrE7j1IgOwiJCZeQfkL7kl0ImmCmAup9RbayWY6K3j1aWzYOCZ+Uu
	 YGUSsa7xmPv4MsBVv52875f1r0d6SDRzzTve0e6zwF77wdt63w0gxdmfQat/bY/YD+XV3
	 wCzEHJJ/oHf4pyNeoYZs9mbec/c/uBjX0LHqHg4cdPcEsTOzvPDoC6dIxszgXqlelZCnh
	 C2l1OA5aZICa7ru99hnN6HBtXQ+KcdxPNRxNNoj+yZErwvJWRslaUk0Ir63pnZCN6USGd
	 ERC4/6kFbPavhH/l6xj5/DBbVj5YzY3bXIurzKUf/YYd6vzqSW2hCXfMg/hIC7S5AzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797370522;
	bh=Q7m6x4UVdA0I0bHA5+fIp5Z66xuSR1NSsggn34gJ3jc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b3cEStV4nfgo/3GoiFcykle2qZKeyAgU8sVvhjbx7L9a013+FWviofL2YFjVZl69a
	 Ezyr1lOKvvcsn5Mw/E8ggSUTJb4AJ+K6ah8OcQ55lNVqbCxDcsq1u1XpN/Y6/gKhto
	 Yu+owXswGW2zZclmr3lcVSzJfdwPYVMDywzgH21+7mTcEiM22qiMveIoL6L89JWNKC
	 OjrhBlnU+OQa4APzX2buaE8sFdnD4QjGlQlUVnfMLVMLC81zvbeOdDg8xutNR1l3RX
	 PRl1igWChibFZxuNZFlaTRCu+/nknpL58vsqh5r5e0uRQLdwFQnqVlmyTDECygeJeM
	 MoyjpUnU2kf0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDDBC40E23;
	Tue, 15 Dec 2026 21:35:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EBEA7372
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 21:35:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D193D81F9E
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 21:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id doeV2aqul_pf for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 21:35:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4389F81F53
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=U5/wEVxu
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4389F81F53
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 21:35:19 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=U5/wEVxuaZkhpteMw9PwGfVQWEDMgynslRS99J+oSA9q/9TV0VoH2mdyCDGmhmDZCgP887BVu5K2IvLiR9aYsfT0kbxmWIwJ81RcP52tM2hlSIzvNmGtMuMf7jnRbQORMez6bdQKJJEyd2I21bHYfC6fXWjHRKJBZqz7u2Ql6zLT4idSj7tp0Ya/SO50rN//iY1dho2eo3x3dkS7C2VfOLn8hWkGsrqxUAYFca/jtnvZUy1v9SOvHn6uETR4Cody9qDhFB/3NN9kiSPU+doGxGUo33GT+tgsoActzDgN0+nDKQd8I+vT+zdGDe6lagVYBBLripjA1anIKmqyALbfwg==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=yUaPFdE5Dfmdtjgri9BtaWxp2J8xLxVQIIdpliGxUyI=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 36982215;
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 21:35:16 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdaB1-00000004Mcs-0a2Z;
 Tue, 15 Dec 2026 22:35:15 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org,  Fiona Klute <fiona.klute@gmx.de>
In-Reply-To: <20261215162828.2411511-1-angelo.compagnucci@gmail.com> (Angelo
 Compagnucci's message of "Tue, 15 Dec 2026 17:28:28 +0100")
References: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
 <20261215162828.2411511-1-angelo.compagnucci@gmail.com>
Date: Tue, 15 Dec 2026 22:35:15 +0100
Message-ID: <87wlpap6r0.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/optee-client: fix the
 S30tee-supplicant stop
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Angelo" == Angelo Compagnucci <angelo.compagnucci@gmail.com> writes:

 > tee-supplicant is started with -d, so it forks by itself and nobody
 > writes the PID file. Stop always fails:

 >   Stopping tee-supplicant: FAIL

 > Run it in the foreground and let start-stop-daemon create the PID
 > file. On stop, wait for the daemon to exit before removing the PID
 > file, like S01syslogd, so that restart does not start a new instance
 > while the old one is still running.

 > -d also made start wait until the TEE device was open. This is not
 > needed: the kernel holds the requests of user space clients until
 > tee-supplicant runs.

 > Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
 > ---
 >  stop() {
 >  	printf 'Stopping %s: ' "$DAEMON"
 > -	start-stop-daemon -K -q -p "$PIDFILE"
 > +	start-stop-daemon -K -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON"
 >  	status=$?
 >  	if [ "$status" -eq 0 ]; then
 >  		echo "OK"
 >  	else
 >  		echo "FAIL"
 > +		return "$status"
 >  	fi
 > +	while start-stop-daemon -K -t -q -p "$PIDFILE" \

Not unique to this startup script, but it is a bit unfortunate that our
scripts only work with the busybox start-stop-daemon applet :/

According to the manual page of the "big" version, -t means:

 -t, --test
    Print actions that would be taken and set appropriate return  value,  but  take  no
    action.

Which indeed is the behaviour:

/usr/sbin/start-stop-daemon --stop --test  -x /usr/bin/emacs
Would send signal 15 to 3628.

Whereas the busybox applet indeed uses -t / --test to check if the
process is still running, more-or-less like -T / --status does for the
"big" variant:

 -T, --status
    Check  for  the  existence of a specified process, and returns an exit status code,
    according to the LSB Init Script Actions (since version 1.16.1).

Ideally we should patch the busybox version to match that, but that
would not be backwards compatible.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
